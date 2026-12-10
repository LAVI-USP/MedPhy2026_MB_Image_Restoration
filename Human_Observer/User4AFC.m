function varargout = User4AFC(varargin)
% User4AFC MATLAB code for User4AFC.fig
%      User4AFC, by itself, creates a new User4AFC or raises the existing
%      singleton*.
%
%      H = User4AFC returns the handle to a new User4AFC or the handle to
%      the existing singleton*.
%
%      User4AFC('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in User4AFC.M with the given input arguments.
%
%      User4AFC('Property','Value',...) creates a new User4AFC or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before User4AFC_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to User4AFC_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help User4AFC

% Last Modified by GUIDE v2.5 07-Nov-2023 15:28:41

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
    'gui_Singleton',  gui_Singleton, ...
    'gui_OpeningFcn', @User4AFC_OpeningFcn, ...
    'gui_OutputFcn',  @User4AFC_OutputFcn, ...
    'gui_LayoutFcn',  [] , ...
    'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before User4AFC is made visible.
function User4AFC_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to User4AFC (see VARARGIN)

% Choose default command line output for User4AFC
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes User4AFC wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = User4AFC_OutputFcn(hObject, eventdata, handles)
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes during object creation, after setting all properties.
function edit1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function edit1_Callback(hObject, eventdata, handles)
% hObject    handle to edit1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit1 as text
%        str2double(get(hObject,'String')) returns contents of edit1 as a double


% --- Executes on button press in pushbutton1.
function pushbutton1_Callback(hObject, eventdata, handles)

% hObject    handle to pushbutton1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% addpath('C:\Users\lavi\Desktop\2AFC - LUCAS\2-AFC ROIs Corrected');

set(handles.edit1,'enable','off');
set(handles.pushbutton1,'enable','off');
set(handles.text2,'visible','on');
set(handles.axes1,'visible','on');
set(handles.axes2,'visible','on');
set(handles.axes3,'visible','on');
set(handles.axes4,'visible','on');
set(handles.text3,'visible','on');
% set(handles.text6,'visible','on');
set(handles.radiobutton1,'visible','on');
set(handles.radiobutton2,'visible','on');
set(handles.radiobutton7,'visible','on');
set(handles.radiobutton8,'visible','on');
set(handles.pushbutton2,'visible','on');
set(handles.pushbutton2,'enable','off');
handles.user=get(handles.edit1,'String');


handles.Contrasts=0.20;for k=2:19 handles.Contrasts(k)=handles.Contrasts(k-1)*0.85; end;handles.Contrasts=100*handles.Contrasts;
%handles.Contrasts=0.102;for k=2:19 handles.Contrasts(k)=handles.Contrasts(k-1); end;handles.Contrasts=100*handles.Contrasts;

%handles.Contrasts(1:5)=[];

%
handles.CurrentContrast=1;
handles.Cumulative=0;

cases = 100;
ROItype={'Noisy'};
%     ROItype={'REST','LD'};
Dose={'100'};
%     Dose={'75','62.5','50','37.5'};
cum=0;
A=randi(4,[cases 1]);
%load('RenannTeste1_100prct.mat')
%     while sum(A==1)~=50
%         A=randi(2,[length(ROItype)*length(Dose)*100 1]);
%     end
%Radom4_WithMC = randperm(cases);
%Radom4_WitouthMC = reshape(randperm(cases*3),[120 3]);
for type=1:length(ROItype)
    for d=1:length(Dose)
        for ROInumber=1:cases
            cum=cum+1;
            Table{cum,1}=ROItype{type};
            Table{cum,2}=Dose{d};
            Table{cum,3}=ROInumber;
            Table{cum,4}=A(cum);
            Table{cum,5}=0;
            Table{cum,6}=0;
            %                 Table{cum,7}=0;
            %                 Table{cum,8}=0;
        end
    end
end
Table = Table(randperm(size(Table, 1)), :);
%     while min(abs(diff(cell2mat(Table(:,3)))))==0
%         Table = Table(randperm(size(Table, 1)), :);
%     end

mkdir("Results\")
save(['Results\' handles.user '_Study1.mat'],'Table');
handles.current=1;
% end

% if isempty(handles.current)
%     set(handles.axes1,'visible','off');
%     set(handles.axes2,'visible','off');
%     set(handles.radiobutton1,'visible','off');
%     set(handles.radiobutton2,'visible','off');
%     set(handles.pushbutton2,'visible','off');
%     set(handles.pushbutton1,'enable','off');
% %     set(handles.radiobutton5,'enable','off');
% %     set(handles.radiobutton6,'enable','off');
%     set(handles.text3,'string','Todas as leituras foram salvas com sucesso!');
% else
handles.Table=Table;

%     if get(handles.radiobutton5,'Value')
%         set(handles.text3,'String','Qual imagem apresenta maior ruído?');
%         handles.taskColumn=5;
%     else
%         set(handles.text3,'String','Qual imagem apresenta maior borramento?');
%         handles.taskColumn=6;
%     end

%     set(handles.radiobutton5,'Enable','off');
%     set(handles.radiobutton6,'Enable','off');
set(handles.text5,'String',[num2str(handles.current) '/' num2str(length(handles.Table))]);

handles.Path=['DataBase_1\' num2str(handles.Contrasts(1)./100) '\' Table{handles.current,1} '\' Table{handles.current,2} 'prct\Set ' num2str(Table{handles.current,3}) '\'];
[num2str(handles.Contrasts(1)) '\' Table{handles.current,1} '\' Table{handles.current,2} 'prct\Set ' num2str(Table{handles.current,3}) ]



if Table{handles.current,4}==1
    %         load(['FD_' num2str(Table{handles.current,3}) '.mat']);
    ROI = double(dicomread([handles.Path 'Crop_Lesion_' num2str(handles.Contrasts(1)) '.dcm']));
    ImgEsquerdaCima=ROI;
    info = dicominfo([handles.Path 'Crop_Lesion_' num2str(handles.Contrasts(1)) '.dcm']);
    yMinEsquerdaCima = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
    yMaxEsquerdaCima = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
    clear ROI
    %         load([Table{handles.current,1} '_' Table{handles.current,2} '_' num2str(Table{handles.current,3}) '.mat']);
    ROI = double(dicomread([handles.Path 'Crop_Without_1.dcm']));
    ImgDireitaCima=ROI;
    info = dicominfo([handles.Path 'Crop_Without_1.dcm']);
    yMinDireitaCima = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
    yMaxDireitaCima = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
    clear ROI
    ROI = double(dicomread([handles.Path 'Crop_Without_2.dcm']));
    ImgEsquerdaBaixo=ROI;
    info = dicominfo([handles.Path 'Crop_Without_2.dcm']);
    yMinEsquerdaBaixo = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
    yMaxEsquerdaBaixo = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
    clear ROI
    ROI = double(dicomread([handles.Path 'Crop_Without_3.dcm']));
    ImgDireitaBaixo=ROI;
    info = dicominfo([handles.Path 'Crop_Without_3.dcm']);
    yMinDireitaBaixo = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
    yMaxDireitaBaixo = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
    clear ROI
elseif Table{handles.current,4}==2
    ROI = double(dicomread([handles.Path 'Crop_Lesion_' num2str(handles.Contrasts(1)) '.dcm']));
    ImgDireitaCima=ROI;
    info = dicominfo([handles.Path 'Crop_Lesion_' num2str(handles.Contrasts(1)) '.dcm']);
    yMinDireitaCima = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
    yMaxDireitaCima = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
    clear ROI
    ROI = double(dicomread([handles.Path 'Crop_Without_1.dcm']));
    ImgEsquerdaCima=ROI;
    info = dicominfo([handles.Path 'Crop_Without_1.dcm']);
    yMinEsquerdaCima = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
    yMaxEsquerdaCima = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
    clear ROI
    ROI = double(dicomread([handles.Path 'Crop_Without_2.dcm']));
    ImgEsquerdaBaixo=ROI;
    info = dicominfo([handles.Path 'Crop_Without_2.dcm']);
    yMinEsquerdaBaixo = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
    yMaxEsquerdaBaixo = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
    clear ROI
    ROI = double(dicomread([handles.Path 'Crop_Without_3.dcm']));
    ImgDireitaBaixo=ROI;
    info = dicominfo([handles.Path 'Crop_Without_3.dcm']);
    yMinDireitaBaixo = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
    yMaxDireitaBaixo = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
    clear ROI
elseif Table{handles.current,4}==3
    ROI = double(dicomread([handles.Path 'Crop_Lesion_' num2str(handles.Contrasts(1)) '.dcm']));
    ImgEsquerdaBaixo=ROI;
    info = dicominfo([handles.Path 'Crop_Lesion_' num2str(handles.Contrasts(1)) '.dcm']);
    yMinEsquerdaBaixo = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
    yMaxEsquerdaBaixo = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
    clear ROI
    ROI = double(dicomread([handles.Path 'Crop_Without_1.dcm']));
    ImgEsquerdaCima=ROI;
    info = dicominfo([handles.Path 'Crop_Without_1.dcm']);
    yMinEsquerdaCima = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
    yMaxEsquerdaCima = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
    clear ROI
    ROI = double(dicomread([handles.Path 'Crop_Without_2.dcm']));
    ImgDireitaCima=ROI;
    info = dicominfo([handles.Path 'Crop_Without_2.dcm']);
    yMinDireitaCima = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
    yMaxDireitaCima = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
    clear ROI
    ROI = double(dicomread([handles.Path 'Crop_Without_3.dcm']));
    ImgDireitaBaixo=ROI;
    info = dicominfo([handles.Path 'Crop_Without_3.dcm']);
    yMinDireitaBaixo = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
    yMaxDireitaBaixo = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
    clear ROI
else
    ROI = double(dicomread([handles.Path 'Crop_Lesion_' num2str(handles.Contrasts(1)) '.dcm']));
    ImgDireitaBaixo=ROI;
    info = dicominfo([handles.Path 'Crop_Lesion_' num2str(handles.Contrasts(1)) '.dcm']);
    yMinDireitaBaixo = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
    yMaxDireitaBaixo = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
    clear ROI
    ROI = double(dicomread([handles.Path 'Crop_Without_1.dcm']));
    ImgEsquerdaCima=ROI;
    info = dicominfo([handles.Path 'Crop_Without_1.dcm']);
    yMinEsquerdaCima = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
    yMaxEsquerdaCima = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
    clear ROI
    ROI = double(dicomread([handles.Path 'Crop_Without_2.dcm']));
    ImgDireitaCima=ROI;
    info = dicominfo([handles.Path 'Crop_Without_2.dcm']);
    yMinDireitaCima = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
    yMaxDireitaCima = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
    clear ROI
    ROI = double(dicomread([handles.Path 'Crop_Without_3.dcm']));
    ImgEsquerdaBaixo=ROI;
    info = dicominfo([handles.Path 'Crop_Without_3.dcm']);
    yMinEsquerdaBaixo = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
    yMaxEsquerdaBaixo = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
    clear ROI
end

% imshow(ImgEsquerdaCima,[yMinEsquerdaCima yMaxEsquerdaCima], 'Parent', handles.axes1, 'InitialMagnification',100);%truesize(handles.axes1,[size(ImgEsquerdaCima)])
% imshow(ImgDireitaCima,[yMinDireitaCima yMaxDireitaCima], 'Parent', handles.axes2, 'InitialMagnification',100);
% imshow(ImgEsquerdaBaixo,[yMinEsquerdaBaixo yMaxEsquerdaBaixo], 'Parent', handles.axes3, 'InitialMagnification',100);
% imshow(ImgDireitaBaixo,[yMinDireitaBaixo yMaxDireitaBaixo], 'Parent', handles.axes4, 'InitialMagnification',100);

imshow(ImgEsquerdaCima,[yMinEsquerdaCima yMaxEsquerdaCima], 'Parent', handles.axes1);%truesize(handles.axes1,[size(ImgEsquerdaCima)])
imshow(ImgDireitaCima,[yMinDireitaCima yMaxDireitaCima], 'Parent', handles.axes2);
imshow(ImgEsquerdaBaixo,[yMinEsquerdaBaixo yMaxEsquerdaBaixo], 'Parent', handles.axes3);
imshow(ImgDireitaBaixo,[yMinDireitaBaixo yMaxDireitaBaixo], 'Parent', handles.axes4);


%     handles.startTime=tic;
% end
handles.Table{handles.current,5} = handles.Contrasts(1);
guidata(hObject, handles);


% --- Executes on button press in radiobutton1.
function radiobutton1_Callback(hObject, eventdata, handles)
set(handles.radiobutton2,'Value',0);
set(handles.radiobutton7,'Value',0);
set(handles.radiobutton8,'Value',0);

if get(handles.radiobutton1,'Value')+get(handles.radiobutton2,'Value')+get(handles.radiobutton7,'Value')+get(handles.radiobutton8,'Value')==1
    set(handles.pushbutton2,'enable','on');
else
    set(handles.pushbutton2,'enable','off');
end
% hObject    handle to radiobutton1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of radiobutton1


% --- Executes on button press in radiobutton2.
function radiobutton2_Callback(hObject, eventdata, handles)
set(handles.radiobutton1,'Value',0);
set(handles.radiobutton7,'Value',0);
set(handles.radiobutton8,'Value',0);

if get(handles.radiobutton1,'Value')+get(handles.radiobutton2,'Value')+get(handles.radiobutton7,'Value')+get(handles.radiobutton8,'Value')==1
    set(handles.pushbutton2,'enable','on');
else
    set(handles.pushbutton2,'enable','off');
end
% hObject    handle to radiobutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of radiobutton2


% --- Executes on button press in radiobutton7.
function radiobutton7_Callback(hObject, eventdata, handles)
set(handles.radiobutton1,'Value',0);
set(handles.radiobutton2,'Value',0);
set(handles.radiobutton8,'Value',0);

if get(handles.radiobutton1,'Value')+get(handles.radiobutton2,'Value')+get(handles.radiobutton7,'Value')+get(handles.radiobutton8,'Value')==1
    set(handles.pushbutton2,'enable','on');
else
    set(handles.pushbutton2,'enable','off');
end
% hObject    handle to radiobutton7 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of radiobutton7


% --- Executes on button press in radiobutton8.
function radiobutton8_Callback(hObject, eventdata, handles)
set(handles.radiobutton1,'Value',0);
set(handles.radiobutton2,'Value',0);
set(handles.radiobutton7,'Value',0);

if get(handles.radiobutton1,'Value')+get(handles.radiobutton2,'Value')+get(handles.radiobutton7,'Value')+get(handles.radiobutton8,'Value')==1
    set(handles.pushbutton2,'enable','on');
else
    set(handles.pushbutton2,'enable','off');
end
% hObject    handle to radiobutton8 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of radiobutton8


% --- Executes on button press in pushbutton2.
function pushbutton2_Callback(hObject, eventdata, handles)

Table=handles.Table;
choice = 1*get(handles.radiobutton1,'value')+2*get(handles.radiobutton2,'value')+3*get(handles.radiobutton7,'value')+4*get(handles.radiobutton8,'value');
Table{handles.current,5}=handles.Contrasts(handles.CurrentContrast);
if choice == Table{handles.current,4}
    set(handles.text6,'Visible','on');
    set(handles.text6,'String','CORRECT');
    set(handles.text6,'ForegroundColor',[0 1 0]);
    pause(1);
    set(handles.text6,'Visible','off');
    op = 1;
    handles.Cumulative=handles.Cumulative+1;
    if handles.Cumulative==3
        handles.Cumulative=0;
        handles.CurrentContrast=min(length(handles.Contrasts),handles.CurrentContrast+1);
    end
else
    set(handles.text6,'Visible','on');
    set(handles.text6,'String','WRONG');
    set(handles.text6,'ForegroundColor',[1 0 0]);
    pause(1);
    set(handles.text6,'Visible','off');
    handles.Cumulative=0;
    handles.CurrentContrast=max(1,handles.CurrentContrast-1);
    op = 0;
end
Table{handles.current,6}=op;

% Table{handles.current,handles.taskColumn+2}=toc(handles.startTime);

handles.Table=Table;
save(['Results\' handles.user '_Study1.mat'],'Table');

handles.current=handles.current+1;

if handles.current>length(handles.Table)
    set(handles.axes1,'visible','off');
    set(handles.axes2,'visible','off');
    set(handles.axes3,'visible','off');
    set(handles.axes4,'visible','off');
    set(handles.radiobutton1,'visible','off');
    set(handles.radiobutton2,'visible','off');
    set(handles.radiobutton7,'visible','off');
    set(handles.radiobutton8,'visible','off');
    set(handles.pushbutton2,'visible','off');
    set(handles.pushbutton1,'enable','off');
    set(handles.text3,'string','Todas as leituras foram salvas com sucesso!');
else
    set(handles.radiobutton1,'Value',0);
    set(handles.radiobutton2,'Value',0);
    set(handles.radiobutton7,'Value',0);
    set(handles.radiobutton8,'Value',0);
    set(handles.pushbutton2,'Enable','off');
    
    handles.Path=['DataBase_1\' num2str(handles.Contrasts(handles.CurrentContrast)/100) '\' Table{handles.current,1} '\' Table{handles.current,2} 'prct\'];
    
    if Table{handles.current,4}==1
        %         load(['FD_' num2str(Table{handles.current,3}) '.mat']);
        ROI = double(dicomread([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Lesion_' num2str(handles.Contrasts(handles.CurrentContrast)) '.dcm']));
        [num2str(handles.Contrasts(handles.CurrentContrast)/100) '\' Table{handles.current,1} '\' Table{handles.current,2} 'prct\Set ' num2str(Table{handles.current,3})]
        ImgEsquerdaCima=ROI;
        info = dicominfo([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Lesion_' num2str(handles.Contrasts(handles.CurrentContrast)) '.dcm']);
        yMinEsquerdaCima = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
        yMaxEsquerdaCima = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
        clear ROI
        %         load([Table{handles.current,1} '_' Table{handles.current,2} '_' num2str(Table{handles.current,3}) '.mat']);
        ROI = double(dicomread([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_1.dcm']));
        ImgDireitaCima=ROI;
        info = dicominfo([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_1.dcm']);
        yMinDireitaCima = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
        yMaxDireitaCima = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
        clear ROI
        ROI = double(dicomread([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_2.dcm']));
        ImgEsquerdaBaixo=ROI;
        info = dicominfo([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_2.dcm']);
        yMinEsquerdaBaixo = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
        yMaxEsquerdaBaixo = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
        clear ROI
        ROI = double(dicomread([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_3.dcm']));
        ImgDireitaBaixo=ROI;
        info = dicominfo([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_3.dcm']);
        yMinDireitaBaixo = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
        yMaxDireitaBaixo = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
        clear ROI
    elseif Table{handles.current,4}==2
        ROI = double(dicomread([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Lesion_' num2str(handles.Contrasts(handles.CurrentContrast)) '.dcm']));
        [num2str(handles.Contrasts(handles.CurrentContrast)/100) '\' Table{handles.current,1} '\' Table{handles.current,2} 'prct\Set ' num2str(Table{handles.current,3})]
        ImgDireitaCima=ROI;
        info = dicominfo([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Lesion_' num2str(handles.Contrasts(handles.CurrentContrast)) '.dcm']);
        yMinDireitaCima= (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
        yMaxDireitaCima = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
        clear ROI
        ROI = double(dicomread([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_1.dcm']));
        ImgEsquerdaCima=ROI;
        info = dicominfo([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_1.dcm']);
        yMinEsquerdaCima = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
        yMaxEsquerdaCima = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
        clear ROI
        ROI = double(dicomread([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_2.dcm']));
        ImgEsquerdaBaixo=ROI;
        info = dicominfo([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_2.dcm']);
        yMinEsquerdaBaixo = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
        yMaxEsquerdaBaixo = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
        clear ROI
        ROI = double(dicomread([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_3.dcm']));
        ImgDireitaBaixo=ROI;
        info = dicominfo([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_3.dcm']);
        yMinDireitaBaixo = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
        yMaxDireitaBaixo = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
        clear ROI
    elseif Table{handles.current,4}==3
        ROI = double(dicomread([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Lesion_' num2str(handles.Contrasts(handles.CurrentContrast)) '.dcm']));
        [num2str(handles.Contrasts(handles.CurrentContrast)/100) '\' Table{handles.current,1} '\' Table{handles.current,2} 'prct\Set ' num2str(Table{handles.current,3})]
        ImgEsquerdaBaixo=ROI;
        info = dicominfo([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Lesion_' num2str(handles.Contrasts(handles.CurrentContrast)) '.dcm']);
        yMinEsquerdaBaixo = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
        yMaxEsquerdaBaixo = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
        clear ROI
        ROI = double(dicomread([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_1.dcm']));
        ImgEsquerdaCima=ROI;
        info = dicominfo([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_1.dcm']);
        yMinEsquerdaCima = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
        yMaxEsquerdaCima = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
        clear ROI
        ROI = double(dicomread([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_2.dcm']));
        ImgDireitaCima=ROI;
        info = dicominfo([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_2.dcm']);
        yMinDireitaCima = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
        yMaxDireitaCima = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
        clear ROI
        ROI = double(dicomread([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_3.dcm']));
        ImgDireitaBaixo=ROI;
        info = dicominfo([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_3.dcm']);
        yMinDireitaBaixo = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
        yMaxDireitaBaixo = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
        clear ROI
    else
        ROI = double(dicomread([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Lesion_' num2str(handles.Contrasts(handles.CurrentContrast)) '.dcm']));
        [num2str(handles.Contrasts(handles.CurrentContrast)/100) '\' Table{handles.current,1} '\' Table{handles.current,2} 'prct\Set ' num2str(Table{handles.current,3})]
        ImgDireitaBaixo=ROI;
        info = dicominfo([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Lesion_' num2str(handles.Contrasts(handles.CurrentContrast)) '.dcm']);
        yMinDireitaBaixo = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
        yMaxDireitaBaixo = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
        clear ROI
        ROI = double(dicomread([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_1.dcm']));
        ImgEsquerdaCima=ROI;
        info = dicominfo([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_1.dcm']);
        yMinEsquerdaCima = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
        yMaxEsquerdaCima = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
        clear ROI
        ROI = double(dicomread([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_2.dcm']));
        ImgDireitaCima=ROI;
        info = dicominfo([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_2.dcm']);
        yMinDireitaCima = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
        yMaxDireitaCima = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
        clear ROI
        ROI = double(dicomread([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_3.dcm']));
        ImgEsquerdaBaixo=ROI;
        info = dicominfo([handles.Path 'Set ' num2str(Table{handles.current,3}) '\Crop_Without_3.dcm']);
        yMinEsquerdaBaixo = (info.WindowCenter(1) - 0.5 * info.WindowWidth(1));
        yMaxEsquerdaBaixo = (info.WindowCenter(1) + 0.5 * info.WindowWidth(1));
        clear ROI
    end
    
    imshow(ImgEsquerdaCima,[yMinEsquerdaCima yMaxEsquerdaCima], 'Parent', handles.axes1, 'InitialMagnification',100);
    imshow(ImgDireitaCima,[yMinDireitaCima yMaxDireitaCima], 'Parent', handles.axes2, 'InitialMagnification',100);
    imshow(ImgEsquerdaBaixo,[yMinEsquerdaBaixo yMaxEsquerdaBaixo], 'Parent', handles.axes3, 'InitialMagnification',100);
    imshow(ImgDireitaBaixo,[yMinDireitaBaixo yMaxDireitaBaixo], 'Parent', handles.axes4, 'InitialMagnification',100);
    
    set(handles.text5,'String',[num2str(handles.current) '/' num2str(length(handles.Table))]);
    
    %     handles.startTime=tic;
end
guidata(hObject, handles);

% hObject    handle to pushbutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --- Executes on key press with focus on figure1 and none of its controls.
function figure1_KeyPressFcn(hObject, eventdata, handles)

if strcmp(get(handles.radiobutton1,'Visible'),'on') && get(handles.radiobutton1,'Value')+get(handles.radiobutton2,'Value')+get(handles.radiobutton7,'Value')+get(handles.radiobutton8,'Value')==1 
    if(strcmp (eventdata.Key , 'return'))
        pushbutton2_Callback(hObject, eventdata, handles)
    end
end


if strcmp(eventdata.Key,'1') && strcmp(get(handles.radiobutton1,'Visible'),'on')
    set(handles.radiobutton2,'Value',0);
    set(handles.radiobutton7,'Value',0);
    set(handles.radiobutton8,'Value',0);
    set(handles.radiobutton1,'Value',1);
end

if strcmp(eventdata.Key,'2') && strcmp(get(handles.radiobutton2,'Visible'),'on')
    set(handles.radiobutton1,'Value',0);
    set(handles.radiobutton7,'Value',0);
    set(handles.radiobutton8,'Value',0);
    set(handles.radiobutton2,'Value',1);
end

if strcmp(eventdata.Key,'3') && strcmp(get(handles.radiobutton2,'Visible'),'on')
    set(handles.radiobutton7,'Value',1);
    set(handles.radiobutton1,'Value',0);
    set(handles.radiobutton2,'Value',0);
    set(handles.radiobutton8,'Value',0);
end

if strcmp(eventdata.Key,'4') && strcmp(get(handles.radiobutton2,'Visible'),'on')
    set(handles.radiobutton8,'Value',1);
    set(handles.radiobutton1,'Value',0);
    set(handles.radiobutton2,'Value',0);
    set(handles.radiobutton7,'Value',0);
end

if get(handles.radiobutton1,'Value')+get(handles.radiobutton2,'Value')+get(handles.radiobutton7,'Value')+get(handles.radiobutton8,'Value')==1
    set(handles.pushbutton2,'enable','on');
else
    set(handles.pushbutton2,'enable','off');
end
% hObject    handle to figure1 (see GCBO)
% eventdata  structure with the following fields (see MATLAB.UI.FIGURE)
%	Key: name of the key that was pressed, in lower case
%	Character: character interpretation of the key(s) that was pressed
%	Modifier: name(s) of the modifier key(s) (i.e., control, shift) pressed
% handles    structure with handles and user data (see GUIDATA)
