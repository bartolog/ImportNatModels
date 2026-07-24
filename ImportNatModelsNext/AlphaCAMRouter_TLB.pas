unit AlphaCAMRouter_TLB;

// ************************************************************************ //
// WARNING                                                                    
// -------                                                                    
// The types declared in this file were generated from data read from a       
// Type Library. If this type library is explicitly or indirectly (via        
// another type library referring to this type library) re-imported, or the   
// 'Refresh' command of the Type Library Editor activated while editing the   
// Type Library, the contents of this file will be regenerated and all        
// manual modifications will be lost.                                         
// ************************************************************************ //

// $Rev: 122765 $
// File generated on 26/05/2026 14:55:19 from Type Library described below.

// ************************************************************************  //
// Type Lib: C:\Program Files\Hexagon\ALPHACAM 2025\Acam.exe\3 (1)
// LIBID: {B397ECE0-9D81-11D2-9904-00104B4AF281}
// LCID: 0
// Helpfile: 
// HelpString: AlphaCAM Router
// DepndLst: 
//   (1) v2.0 stdole, (C:\Windows\SysWOW64\stdole2.tlb)
// SYS_KIND: SYS_WIN32
// Errors:
//   Hint: Enum Member 'acamGrooveROUGH' of 'AcamGrooveProcess' changed to 'acamGrooveROUGH_'
//   Hint: Parameter 'Type' of IAlphaCamApp.GetAlphaCamFileName changed to 'Type_'
//   Hint: Parameter 'Type' of IAlphaCamApp.OpenExternalFile changed to 'Type_'
//   Hint: Parameter 'Type' of IAlphaCamApp.GetAlphaCamFileNameEx changed to 'Type_'
//   Hint: Parameter 'On' of IDrawing.SetXORMode changed to 'On_'
//   Hint: Parameter 'Type' of IDrawing.SetToolSideAuto changed to 'Type_'
//   Hint: Parameter 'Type' of IDrawing.UserGet2DPointWithRubberBand changed to 'Type_'
//   Hint: Parameter 'Function' of IDrawing.UserGet2DPointWithCallBack changed to 'Function_'
//   Hint: Parameter 'On' of IDrawing.SetXORAnyColorMode changed to 'On_'
//   Hint: Parameter 'Function' of IDrawing.UserGet3DPointWithCallBack changed to 'Function_'
//   Hint: Parameter 'Type' of IDrawing.SaveStlFile changed to 'Type_'
//   Hint: Parameter 'Type' of IDrawing.SaveStlBinaryFile changed to 'Type_'
//   Hint: Parameter 'Type' of IDrawing.SetSolidPartAsStock changed to 'Type_'
//   Hint: Parameter 'Type' of IDrawing.SaveExternalFile changed to 'Type_'
//   Hint: Parameter 'Type' of IDrawing.SaveExternalFileEx changed to 'Type_'
//   Hint: Parameter 'Type' of IPath.AddSupportTag changed to 'Type_'
//   Hint: Parameter 'Type' of IWorkPlane.MakeLocalAxisHorizontalEx changed to 'Type_'
//   Hint: Parameter 'Type' of ISurface.GenerateFacets changed to 'Type_'
//   Hint: Parameter 'Type' of IElement.Redraw changed to 'Type_'
//   Hint: Symbol 'Type' renamed to 'type_'
//   Hint: Parameter 'Type' of IMillData.RemoveGeometry changed to 'Type_'
//   Hint: Parameter 'Type' of IMillData.AddGeometry changed to 'Type_'
//   Hint: Parameter 'On' of IViewWindow.SetRotationPoint changed to 'On_'
//   Hint: Parameter 'Function' of IFrame.AddMenuItem changed to 'Function_'
//   Hint: Parameter 'Function' of IFrame.AddMenuItem2 changed to 'Function_'
//   Hint: Parameter 'Function' of IFrame.AddMenuItem3 changed to 'Function_'
//   Hint: Parameter 'Function' of IFrame.RegisterImportFunction changed to 'Function_'
//   Hint: Parameter 'Function' of IFrame.AddMenuItem4 changed to 'Function_'
//   Hint: Parameter 'Function' of IFrame.AddCommand changed to 'Function_'
//   Hint: Parameter 'Function' of IFrame.RegisterImportFunction2 changed to 'Function_'
//   Hint: Parameter 'Type' of IFrame.GetProjectBarPage changed to 'Type_'
//   Hint: Parameter 'Function' of IFrame.RegisterExportFunction changed to 'Function_'
//   Hint: Parameter 'Function' of IFrame.AddMenuItem32 changed to 'Function_'
//   Hint: Parameter 'Function' of IFrame.AddMenuItem42 changed to 'Function_'
//   Hint: Parameter 'Function' of IFrame.RegisterMessageBarCommand changed to 'Function_'
//   Hint: Member 'String' of 'IVersionInformation' changed to 'String_'
//   Hint: Parameter 'Function' of IFrameEx.RegisterPreTranslateMessageHook changed to 'Function_'
//   Hint: Member 'In' of 'IPostVariables' changed to 'In_'
//   Hint: Parameter 'Type' of IAddInInterfaceEvents.AfterInputCad changed to 'Type_'
//   Hint: Parameter 'Type' of IAddInInterfaceEvents.BeforeInputCad changed to 'Type_'
// ************************************************************************ //
{$TYPEDADDRESS OFF} // Unit must be compiled without type-checked pointers. 
{$WARN SYMBOL_PLATFORM OFF}
{$WRITEABLECONST ON}
{$VARPROPSETTER ON}
{$ALIGN 4}

interface

uses Winapi.Windows, System.Classes, System.Variants, System.Win.StdVCL, Vcl.Graphics, Vcl.OleServer, Winapi.ActiveX;
  

// *********************************************************************//
// GUIDS declared in the TypeLibrary. Following prefixes are used:        
//   Type Libraries     : LIBID_xxxx                                      
//   CoClasses          : CLASS_xxxx                                      
//   DISPInterfaces     : DIID_xxxx                                       
//   Non-DISP interfaces: IID_xxxx                                        
// *********************************************************************//
const
  // TypeLibrary Major and minor versions
  AlphaCAMRouterMajorVersion = 1;
  AlphaCAMRouterMinorVersion = 0;

  LIBID_AlphaCAMRouter: TGUID = '{B397ECE0-9D81-11D2-9904-00104B4AF281}';

  IID_IV75Acam: TGUID = '{46E2D790-60B3-4968-AF05-EA319DDF90E1}';
  IID_IAlphaCamApp: TGUID = '{88A2FF74-4309-11D2-9861-00104B4AF281}';
  IID_IDrawing: TGUID = '{1A172592-4565-11D2-9866-00104B4AF281}';
  IID_IPath: TGUID = '{995E5092-462D-11D2-9869-00104B4AF281}';
  IID_ILayer: TGUID = '{E1881172-47BA-11D2-986F-00104B4AF281}';
  IID_IPaths: TGUID = '{AFA20680-8305-11D2-98D1-00104B4AF281}';
  IID_IDragEvents: TGUID = '{2305DF30-7966-11D2-829E-0060085800A1}';
  IID_ISplines: TGUID = '{D7DBEEA0-4D89-11D3-B58E-00C0DF227F4A}';
  IID_ISpline: TGUID = '{0691D8C2-4AE8-11D2-9876-00104B4AF281}';
  IID_IWorkPlane: TGUID = '{93A00BA1-47D0-11D2-826C-0060085800A1}';
  IID_ITexts: TGUID = '{8A797EB1-A83F-11D4-B755-00C0DF227F4A}';
  IID_IText: TGUID = '{1F2CBFE0-A785-11D4-B754-00C0DF227F4A}';
  IID_ITextLines: TGUID = '{8A797EB5-A83F-11D4-B755-00C0DF227F4A}';
  IID_ITextLine: TGUID = '{8A797EB3-A83F-11D4-B755-00C0DF227F4A}';
  IID_ISolidParts: TGUID = '{7AB8ACCC-D93B-4F93-8299-DA64311E6BA5}';
  IID_ISolidPart: TGUID = '{7BE114F4-5068-4B93-936B-0225080535EF}';
  IID_ISurfaces: TGUID = '{DE21E4A0-5421-11D3-B597-00C0DF227F4A}';
  IID_ISurface: TGUID = '{0691D8C4-4AE8-11D2-9876-00104B4AF281}';
  IID_ITrimBoundarys: TGUID = '{38A200B2-562E-11D3-B59B-00C0DF227F4A}';
  IID_ITrimBoundary: TGUID = '{38A200B0-562E-11D3-B59B-00C0DF227F4A}';
  IID_IElement: TGUID = '{A6185F82-45D5-11D2-9868-00104B4AF281}';
  IID_ICircleProperties: TGUID = '{51B9AE22-4825-11D2-9870-00104B4AF281}';
  IID_IMillTool: TGUID = '{CBA3E9D4-4A22-11D2-9874-00104B4AF281}';
  IID_ITurnProgrammingPoints: TGUID = '{3B7E7C90-CECD-11D4-B796-00C0DF227F4A}';
  IID_ITurnProgrammingPoint: TGUID = '{8045F7E0-CE01-11D4-B794-00C0DF227F4A}';
  IID_IAPTTool: TGUID = '{A23A4D4D-DAD5-48E5-8BDD-9872F45C770F}';
  IID_IToolTurret: TGUID = '{9A69AF21-63F1-434D-A474-9BAB9236DC4D}';
  IID_IToolInTurrets: TGUID = '{948C006C-FA94-4D20-B8EB-37EEEC772C16}';
  IID_IToolInTurret: TGUID = '{D244B451-4CC2-40B1-94CC-FC2DAB98A190}';
  IID_IMultiDrillUnit: TGUID = '{5801DE41-4550-4C9A-919F-EBEB20A58D4F}';
  IID_IMDUToolStations: TGUID = '{220E23EE-5053-4F13-AD98-B0AA6D285C7E}';
  IID_IMDUToolStation: TGUID = '{0B030BFF-A2F4-4257-8562-CCA102D80689}';
  IID_IMDUToolLocationPoints: TGUID = '{F4B3BDFD-1862-4206-825D-E29A6904BA4D}';
  IID_IMDUToolLocationPoint: TGUID = '{7B3E6811-CEA3-4F00-9CE3-FCCED3520D70}';
  IID_IMillData: TGUID = '{CBA3E9D6-4A22-11D2-9874-00104B4AF281}';
  IID_IMillManualToolPath: TGUID = '{B8038580-A9A6-11D2-9919-00104B4AF281}';
  IID_IMillDataMachiningEngine: TGUID = '{DF9A9D84-4082-430E-96E5-BDCEB237AADC}';
  IID_IAlphacamObjects: TGUID = '{A5461983-0C43-4A40-9C99-BCB65271294F}';
  IID_ILeadData: TGUID = '{C2B55B33-7079-4495-926A-4F1A7961C52A}';
  IID_ILeadData3D: TGUID = '{DD1DDF49-CBEF-4FBC-8E7E-28D8D700539C}';
  IID_IWheelCutData: TGUID = '{15BB4321-E001-43DD-B90E-0EAD8496D824}';
  IID_ICut2GeosData: TGUID = '{FDC0A3D7-3637-4C53-B086-6D5626EEF7F3}';
  IID_IWheelCutSurfaceData: TGUID = '{D38EFD6D-F3CA-4AB7-AFC2-EBD515A57860}';
  IID_ITagData: TGUID = '{168BC969-8CFB-43FC-BA6D-AC4E3F02D1A5}';
  IID_IRectangleProperties: TGUID = '{D90170C0-89FC-11D2-98DF-00104B4AF281}';
  IID_IElements: TGUID = '{9F4323F0-A87B-11D2-9917-00104B4AF281}';
  IID_ILaserData: TGUID = '{A04EAD00-CE41-11D2-B4B9-00C0DF227F4A}';
  IID_ILaserManualToolPath: TGUID = '{B83AD176-740A-46CF-BC50-926903796D07}';
  IID_IWireData: TGUID = '{5D5DF2A0-5937-11D2-9890-00104B4AF281}';
  IID_ITurnData: TGUID = '{DB20F6E0-A006-11D2-9909-00104B4AF281}';
  IID_ITurnThreadData: TGUID = '{9FE24212-3F47-49CB-8B12-5AFC3108778A}';
  IID_ITurnManualToolPath: TGUID = '{97A5991D-EAAF-42F7-B4DC-D28414EB9BA6}';
  IID_ITurnGrooveData: TGUID = '{09F043B0-E2F6-4AEF-90D0-5D4AB7733C33}';
  IID_ITurnGrooveFinishData: TGUID = '{4490A249-3F48-4F6C-A71B-192BCF086262}';
  IID_IGeoBitmap: TGUID = '{9907F5FB-BB73-415F-82C5-423945E70F89}';
  IID_IPolyLine: TGUID = '{2EBF8F66-48A8-11D2-9872-00104B4AF281}';
  IID_IGeo2D: TGUID = '{2EBF8F62-48A8-11D2-9872-00104B4AF281}';
  IID_IGeoCad: TGUID = '{2EBF8F64-48A8-11D2-9872-00104B4AF281}';
  IID_IMaterial: TGUID = '{2EBF8F6A-48A8-11D2-9872-00104B4AF281}';
  IID_IMaterials: TGUID = '{7510A510-7DAC-11D2-98CC-00104B4AF281}';
  IID_IWorkPlanes: TGUID = '{77E7C430-8777-11D2-98D8-00104B4AF281}';
  IID_ILayers: TGUID = '{77E7C432-8777-11D2-98D8-00104B4AF281}';
  IID_IOperations: TGUID = '{31C27FD6-AA56-11D2-991A-00104B4AF281}';
  IID_IOperation: TGUID = '{31C27FD0-AA56-11D2-991A-00104B4AF281}';
  IID_ISubOperations: TGUID = '{31C27FD4-AA56-11D2-991A-00104B4AF281}';
  IID_ISubOperation: TGUID = '{31C27FD2-AA56-11D2-991A-00104B4AF281}';
  IID_IDrawingOptions: TGUID = '{C445AB60-AB35-11D2-991C-00104B4AF281}';
  IID_IFastGeometry: TGUID = '{1BCB8440-CF13-11D2-B4BA-00C0DF227F4A}';
  IID_IDimension: TGUID = '{0691D8C6-4AE8-11D2-9876-00104B4AF281}';
  IID_IViewWindows: TGUID = '{DD5ECCE1-C0F1-4FEC-A8D3-7D5C899DBE37}';
  IID_IViewWindow: TGUID = '{491E7F83-8B72-47C8-919C-D07528DB8D4F}';
  IID_IClamps: TGUID = '{D785C78E-A86C-4F70-B304-E332A46C25E4}';
  IID_IClamp: TGUID = '{61EEB91B-A400-4579-B20E-D2DA9FF865CF}';
  IID_IWorkpieces: TGUID = '{CC1D6143-4939-4004-87F6-15595A568DE7}';
  IID_IWorkpiece: TGUID = '{B981D40A-6B02-4DE4-967B-E038E9DDC992}';
  IID_IMachineConfiguration: TGUID = '{DED8D23F-2F81-4E8F-8C87-2567B7747552}';
  IID_IMachineComponents: TGUID = '{BC65161F-F3B7-4558-ACA3-33C561ED9D8A}';
  IID_IMachineComponent: TGUID = '{2943E4E6-6AD8-470D-88FD-58EC735C529F}';
  IID_ISnapData: TGUID = '{FB81ED10-4117-45A7-97B8-D27D87D39422}';
  IID_ILatheMachineConfiguration: TGUID = '{4F21326B-FC0F-4F68-804E-46EFE2B0ABC8}';
  IID_IR2V: TGUID = '{E4168E30-1627-4076-BADE-06B5713B3FF3}';
  IID_IShadedBall: TGUID = '{6E6C9DF3-67AB-404D-AC7C-048ED8FD86BC}';
  IID_IToolTurrets: TGUID = '{B9B332B7-3D60-41ED-A8ED-36E6DE3BBC7F}';
  IID_IPathsBuilder: TGUID = '{6C9958D6-E9D7-4A7D-8F19-815DE56426E0}';
  IID_ICadInputSettings: TGUID = '{CBA3E9D2-4A22-11D2-9874-00104B4AF281}';
  IID_IFrame: TGUID = '{0691D8C8-4AE8-11D2-9876-00104B4AF281}';
  IID_ICommandItem: TGUID = '{69FA97B3-058A-48FB-9452-9885690B060F}';
  IID_IAddInInterface: TGUID = '{8BB17353-A551-49FC-9A28-FC7D7A8FF6E9}';
  IID_IAddInNotifications: TGUID = '{690F4EB7-8AE4-45CB-8D37-9F82EBC782A5}';
  IID_IAddInPostInterface: TGUID = '{7DED3157-7BDE-4C7D-AAF2-2FAA7E8E458A}';
  IID_IMachiningDefaults: TGUID = '{9E4A84DD-D691-4487-A5B0-074A3C465368}';
  IID_IThreadDefinition: TGUID = '{3E649B2C-BFDF-430C-85AC-F10BDA83F8C4}';
  IID_IMillStyles: TGUID = '{8B094028-8953-4FF0-8620-AD702F3BC43B}';
  IID_IMillStyle: TGUID = '{9CD483EC-5857-4E51-983B-E12E3BF05A1A}';
  IID_IMillSubStyles: TGUID = '{9D5C996E-EED5-4F87-B9E3-C538903BD472}';
  IID_IMillSubStyle: TGUID = '{EEFAE870-5F85-4487-B81F-88A3F45C4C15}';
  IID_IPostConfigure: TGUID = '{BDD0ABDF-A914-4898-8D17-BB0C4B7810E9}';
  IID_IPostFormat: TGUID = '{07B47F36-BF7D-42A3-973E-176F0BE4C5B4}';
  IID_IPostUserVariable: TGUID = '{58E4401F-125E-4299-8B75-0E042D9ECE98}';
  IID_IVersionInformation: TGUID = '{C6137735-D900-403A-AFF5-CED413FC623E}';
  IID_ILicense: TGUID = '{214DE706-D211-4A06-84C3-6CB3044A4685}';
  IID_IUncopyableAttribute: TGUID = '{465D47A0-CF4E-4CF0-96C3-02BA5D6DD992}';
  IID_IDrawings: TGUID = '{3B1E77B8-89A5-426C-8B2D-C736FB3F36AD}';
  IID_IParametricSketch: TGUID = '{DAD31063-D837-4E00-BFE0-0F58E0028F42}';
  IID_IApplicationOptions: TGUID = '{9090271C-4C30-4C2C-B5A9-1D054CA38DBD}';
  CLASS_Drawing: TGUID = '{1A172593-4565-11D2-9866-00104B4AF281}';
  CLASS_Element: TGUID = '{A6185F83-45D5-11D2-9868-00104B4AF281}';
  CLASS_Elements: TGUID = '{9F4323F1-A87B-11D2-9917-00104B4AF281}';
  IID_IDragDummy: TGUID = '{58226141-B459-11D2-9931-00104B4AF281}';
  CLASS_DragEvents: TGUID = '{2305DF31-7966-11D2-829E-0060085800A1}';
  IID_IPathEx: TGUID = '{C86C5060-E245-11D3-B65D-00C0DF227F4A}';
  CLASS_Path: TGUID = '{995E5093-462D-11D2-9869-00104B4AF281}';
  CLASS_Paths: TGUID = '{AFA20681-8305-11D2-98D1-00104B4AF281}';
  CLASS_Layer: TGUID = '{E1881173-47BA-11D2-986F-00104B4AF281}';
  CLASS_Layers: TGUID = '{77E7C433-8777-11D2-98D8-00104B4AF281}';
  CLASS_WorkPlane: TGUID = '{93A00BA2-47D0-11D2-826C-0060085800A1}';
  CLASS_WorkPlanes: TGUID = '{77E7C431-8777-11D2-98D8-00104B4AF281}';
  CLASS_CircleProperties: TGUID = '{51B9AE23-4825-11D2-9870-00104B4AF281}';
  CLASS_Geo2D: TGUID = '{2EBF8F63-48A8-11D2-9872-00104B4AF281}';
  CLASS_GeoCad: TGUID = '{2EBF8F65-48A8-11D2-9872-00104B4AF281}';
  CLASS_PolyLine: TGUID = '{2EBF8F67-48A8-11D2-9872-00104B4AF281}';
  CLASS_Material: TGUID = '{2EBF8F6B-48A8-11D2-9872-00104B4AF281}';
  CLASS_Materials: TGUID = '{7510A511-7DAC-11D2-98CC-00104B4AF281}';
  CLASS_CadInputSettings: TGUID = '{CBA3E9D3-4A22-11D2-9874-00104B4AF281}';
  CLASS_Spline: TGUID = '{0691D8C3-4AE8-11D2-9876-00104B4AF281}';
  CLASS_Surface: TGUID = '{0691D8C5-4AE8-11D2-9876-00104B4AF281}';
  CLASS_Dimension: TGUID = '{0691D8C7-4AE8-11D2-9876-00104B4AF281}';
  IID_IFrameEx: TGUID = '{02F32510-FB5B-49DF-8099-B8F2786E3195}';
  CLASS_Frame: TGUID = '{0691D8C9-4AE8-11D2-9876-00104B4AF281}';
  CLASS_RectangleProperties: TGUID = '{D90170C1-89FC-11D2-98DF-00104B4AF281}';
  CLASS_MillTool: TGUID = '{CBA3E9D5-4A22-11D2-9874-00104B4AF281}';
  CLASS_MillData: TGUID = '{CBA3E9D7-4A22-11D2-9874-00104B4AF281}';
  CLASS_WireData: TGUID = '{5D5DF2A1-5937-11D2-9890-00104B4AF281}';
  CLASS_TurnData: TGUID = '{DB20F6E1-A006-11D2-9909-00104B4AF281}';
  CLASS_LaserData: TGUID = '{A04EAD01-CE41-11D2-B4B9-00C0DF227F4A}';
  CLASS_MillManualToolPath: TGUID = '{B8038581-A9A6-11D2-9919-00104B4AF281}';
  CLASS_Operation: TGUID = '{31C27FD1-AA56-11D2-991A-00104B4AF281}';
  CLASS_Operations: TGUID = '{31C27FD7-AA56-11D2-991A-00104B4AF281}';
  CLASS_SubOperation: TGUID = '{31C27FD3-AA56-11D2-991A-00104B4AF281}';
  CLASS_SubOperations: TGUID = '{31C27FD5-AA56-11D2-991A-00104B4AF281}';
  CLASS_DrawingOptions: TGUID = '{C445AB61-AB35-11D2-991C-00104B4AF281}';
  CLASS_FastGeometry: TGUID = '{1BCB8441-CF13-11D2-B4BA-00C0DF227F4A}';
  CLASS_Splines: TGUID = '{D7DBEEA1-4D89-11D3-B58E-00C0DF227F4A}';
  CLASS_Surfaces: TGUID = '{DE21E4A1-5421-11D3-B597-00C0DF227F4A}';
  CLASS_TrimBoundary: TGUID = '{38A200B1-562E-11D3-B59B-00C0DF227F4A}';
  CLASS_TrimBoundarys: TGUID = '{38A200B3-562E-11D3-B59B-00C0DF227F4A}';
  CLASS_Text: TGUID = '{1F2CBFE1-A785-11D4-B754-00C0DF227F4A}';
  CLASS_Texts: TGUID = '{8A797EB2-A83F-11D4-B755-00C0DF227F4A}';
  CLASS_TextLine: TGUID = '{8A797EB4-A83F-11D4-B755-00C0DF227F4A}';
  CLASS_TextLines: TGUID = '{8A797EB6-A83F-11D4-B755-00C0DF227F4A}';
  CLASS_TurnProgrammingPoint: TGUID = '{8045F7E1-CE01-11D4-B794-00C0DF227F4A}';
  CLASS_TurnProgrammingPoints: TGUID = '{3B7E7C91-CECD-11D4-B796-00C0DF227F4A}';
  CLASS_MachiningDefaults: TGUID = '{C5C1798D-82FD-4576-BBBD-CD2980E3637A}';
  CLASS_TurnThreadData: TGUID = '{4AC458D5-769F-4476-B09C-9401AFE2C73B}';
  CLASS_ThreadDefinition: TGUID = '{DF17868A-03B7-45CC-AE99-D30FF694BDEC}';
  CLASS_TurnManualToolPath: TGUID = '{F9B54F70-BCB0-491A-9594-3CFC959B3FBC}';
  CLASS_MillSubStyle: TGUID = '{788970FD-0C2F-4ABB-9037-501AEDE1FCB5}';
  CLASS_MillSubStyles: TGUID = '{70DB92B9-E777-4D40-9E74-43669BE61173}';
  CLASS_MillStyle: TGUID = '{AD93FD8D-D8F6-4939-8456-192FD1F5FA69}';
  CLASS_MillStyles: TGUID = '{6FE7BBFC-1745-436D-9BD9-636225B24D4A}';
  CLASS_LeadData: TGUID = '{3A5AA9A4-885F-40BF-8F4C-56E931C316E8}';
  CLASS_ViewWindow: TGUID = '{4824BA45-41F1-474D-AB8E-ABA3A16BAAE2}';
  CLASS_ViewWindows: TGUID = '{CF3A1DA1-CEA1-4D59-A2CD-46682EDA85DA}';
  IID_IPostData: TGUID = '{D78DBB1C-8A79-4937-817E-C460669C73DC}';
  IID_IPostVariables: TGUID = '{B9136A81-3663-4A7D-B7BC-C8D6D88AD3E4}';
  IID_IPostArrayVariables: TGUID = '{434E4AB0-B46B-4869-93AA-13E474390A04}';
  IID_IPostSimulation: TGUID = '{FEF0652E-2941-49DB-A374-EE59BBF8CD7C}';
  CLASS_PostData: TGUID = '{BCAE0827-7F49-4107-8608-3F0F5A558445}';
  CLASS_PostVariables: TGUID = '{3BCCDE8B-0909-45B4-879F-82695B75A470}';
  CLASS_PostConfigure: TGUID = '{4EF62768-2BC2-4EBC-BEB0-7DA6A270CDE1}';
  CLASS_PostFormat: TGUID = '{25C0FFFF-E016-4407-AEA1-66194C7FD602}';
  CLASS_PostUserVariable: TGUID = '{67988C21-5D51-4DF5-81F6-9B126F67531D}';
  CLASS_PostArrayVariables: TGUID = '{695D0E79-D47B-4CF0-BB36-902284547038}';
  CLASS_PostSimulation: TGUID = '{6FBB677E-90D4-4C7E-820B-73AF948714BD}';
  CLASS_LaserManualToolPath: TGUID = '{ED30506A-FCB2-4B6C-82C6-17E680B2D85B}';
  CLASS_Clamp: TGUID = '{1664B340-AB45-469F-828B-C06BDFA69D4E}';
  CLASS_Clamps: TGUID = '{F7FD76B0-B03A-4C89-81CD-0852C6610CA9}';
  IID_ISolidPartEx: TGUID = '{BC20FE31-B433-48F3-B7D0-C4D68C9C3842}';
  IID_IPartFacets: TGUID = '{6AD450F4-68BC-4157-A65A-6D3B5BDFDDAD}';
  IID_ISolidPartFaceList: TGUID = '{601E4BD6-ECFC-4484-B2DD-10688FD250AB}';
  CLASS_SolidPart: TGUID = '{56CAB1BB-9B51-4AF6-8949-B9D411D7EBA2}';
  CLASS_SolidParts: TGUID = '{9A190ABC-6BC2-4B43-AFED-5D232EC3455A}';
  CLASS_Workpiece: TGUID = '{A5180CCB-831E-47B0-AC98-863AA5B71661}';
  CLASS_Workpieces: TGUID = '{70497C7A-2562-4648-8EB3-EFC6395672FB}';
  CLASS_VersionInformation: TGUID = '{0FC02046-CA31-4947-855C-34D18D76180C}';
  CLASS_License: TGUID = '{28AA001D-94E1-44AB-9571-E5E4E3BDB103}';
  CLASS_MachineConfiguration: TGUID = '{93E13064-D62C-49A5-940A-D505C9C5D3C8}';
  CLASS_MachineComponent: TGUID = '{2695AF75-E90A-41E6-AB42-621524C18ADC}';
  CLASS_MachineComponents: TGUID = '{5BD2BB7E-01AF-41CA-BC74-400B96CDF279}';
  CLASS_SnapData: TGUID = '{AAD9A2D0-2B6A-41A6-8C16-DCB42ED0C284}';
  CLASS_V75AcamRouter: TGUID = '{73C32E9E-BC14-40D2-995B-F28F7CCD9F23}';
  CLASS_V75AcamMill: TGUID = '{EF71399F-0E4D-4241-8064-43E5D4DDB039}';
  CLASS_V75AcamTurning: TGUID = '{E8B7237D-652B-4935-95FE-A56F855AE3A1}';
  CLASS_V75AcamMarble: TGUID = '{05D966C9-B6C6-449A-B2CB-9E106AAF0751}';
  CLASS_V75AcamLaser: TGUID = '{CEB9F8B6-3F9C-48C6-95EC-7A4C87E2368C}';
  CLASS_V75AcamWire: TGUID = '{778EB20F-BD40-4FCF-945C-0C37355B8091}';
  CLASS_V75AcamProutaps: TGUID = '{0F1D8A94-07B5-41C1-980B-DF1FDF086070}';
  CLASS_V75AcamCADExpress: TGUID = '{45554CEC-3297-4F98-A54E-3695482753E1}';
  CLASS_GeoBitmap: TGUID = '{0664B724-5F89-4956-9008-F6937EC09FB5}';
  CLASS_LatheMachineConfiguration: TGUID = '{7078B85E-5266-4451-8FA4-98EC1EF09575}';
  CLASS_MillDataMachiningEngine: TGUID = '{A5DB3F3E-3C29-4C82-9FCE-7A3F17DBD3BC}';
  CLASS_R2V: TGUID = '{25A26BC6-208D-4E33-8954-4D9CDD688EA5}';
  CLASS_TurnGrooveData: TGUID = '{9C39F211-B84B-4226-BDE2-27D23BD65359}';
  CLASS_TurnGrooveFinishData: TGUID = '{D0371D2B-9FD2-42E1-9021-5EE95FBFB2C2}';
  CLASS_UncopyableAttribute: TGUID = '{E41E66B0-5B60-47DC-8FBF-45EFAD310868}';
  CLASS_AlphacamObjects: TGUID = '{90BD78C1-F7E0-43D3-BA8D-E8E54011A371}';
  CLASS_LeadData3D: TGUID = '{29E5AB49-9269-4D4A-AFC3-450BDF0A037D}';
  IID_ICommandItemEvents: TGUID = '{2AFB8D37-E60B-474D-A203-12A2E192A108}';
  CLASS_CommandItem: TGUID = '{346E1E5C-F921-4032-9450-8FEAF631C16C}';
  CLASS_Drawings: TGUID = '{B5934220-26A2-4D85-ABE4-A0F5BD0D3EAE}';
  CLASS_APTTool: TGUID = '{006099CD-5C4E-45DE-9E97-059DB53AEB7C}';
  CLASS_ShadedBall: TGUID = '{73A3811F-A7BA-405B-B431-D8B1C6728A83}';
  CLASS_WheelCutData: TGUID = '{A601B21B-AD8C-4300-BEB7-1F6ED2CA7029}';
  CLASS_Cut2GeosData: TGUID = '{E004BC35-DBE4-4B23-8510-09B0C1F6D010}';
  CLASS_ToolInTurret: TGUID = '{B6F7016C-72A3-47F9-9EFE-9B1EF151C159}';
  CLASS_ToolInTurrets: TGUID = '{11E6CDF5-040F-4F7B-B1DC-4C82B2FFA744}';
  CLASS_ToolTurret: TGUID = '{79D666FA-0452-4501-A21C-445C32443526}';
  CLASS_ToolTurrets: TGUID = '{AFE918AA-0A46-4C32-82FF-B58364E2403D}';
  CLASS_WheelCutSurfaceData: TGUID = '{83C53E55-4241-4138-A654-08F9A01E7162}';
  CLASS_MultiDrillUnit: TGUID = '{B3C00D86-3BB9-40C5-AB61-7FBCACBC673B}';
  CLASS_MDUToolStation: TGUID = '{34776604-B462-4E17-870A-4ADB96731F47}';
  CLASS_MDUToolStations: TGUID = '{E0483214-5537-45B0-B896-478847AFAE11}';
  CLASS_MDUToolLocationPoint: TGUID = '{D8315686-32F0-463D-93BF-8782D6F31CD9}';
  CLASS_MDUToolLocationPoints: TGUID = '{5218B18E-769C-4522-8C75-5D8F033005E0}';
  CLASS_TagData: TGUID = '{73EF977E-C2CD-4DA9-AC3C-814890E97B9E}';
  CLASS_ParametricSketch: TGUID = '{9781F551-A408-4E39-A500-80853540EF13}';
  IID_IAddInInterfaceEvents: TGUID = '{56F026E6-5652-4D6F-B2B5-11AF5B1AD6BB}';
  IID_IEventData: TGUID = '{949CFE96-84C5-47F2-9507-C8163574E28C}';
  IID_IEventDataFileName: TGUID = '{77E86870-80A6-46B4-AA07-6D19A98EB74F}';
  IID_IEventDataUIVersion: TGUID = '{82C3BA5D-6123-45DC-B520-C010B570776A}';
  IID_IEventDataText: TGUID = '{EBFCE0CC-9046-421F-A893-E584D9CA699A}';
  CLASS_AddInInterface: TGUID = '{0B8997BF-4DF7-425E-9769-862D4F7A1812}';
  IID_IAddInNotificationsEvents: TGUID = '{94E69F72-F0C3-4615-8531-DC1659419773}';
  CLASS_AddInNotifications: TGUID = '{E78ECB30-4AEA-4149-B4DD-B62DFFFC35AE}';
  CLASS_EventData: TGUID = '{643B0790-92AA-4F15-9E0E-E9D798B32BF0}';
  CLASS_EventDataFileName: TGUID = '{BF6E0E03-DAA9-4D50-AEE9-080D2FB07871}';
  CLASS_EventDataUIVersion: TGUID = '{ECFBFEA9-281D-4E03-BE84-7082CF9783E6}';
  CLASS_EventDataText: TGUID = '{ED2E122E-BB31-4C82-ACFF-A831F09BE86A}';
  CLASS_PathsBuilder: TGUID = '{8BFD0C6C-16E0-4233-834A-FC29F7BAA5B6}';
  CLASS_ApplicationOptions: TGUID = '{6AE9455E-2793-42F0-8A87-EB2EFAB65AE6}';
  IID_IAddInPostInterfaceEvents: TGUID = '{5F114C37-7162-4769-ABED-35F02A4AC192}';
  CLASS_AddInPostInterface: TGUID = '{FCA4899B-F9E5-456E-AF05-048DD0719CF2}';
  CLASS_App: TGUID = '{4FBD3D30-9E88-11D2-9906-00104B4AF281}';

// *********************************************************************//
// Declaration of Enumerations defined in Type Library                    
// *********************************************************************//
// Constants for enum AcamToolInOut
type
  AcamToolInOut = TOleEnum;
const
  acamOUTSIDE = $FFFFFFFF;
  acamON_CENTER = $00000000;
  acamINSIDE = $00000001;

// Constants for enum AcamToolSide
type
  AcamToolSide = TOleEnum;
const
  acamRIGHT = $FFFFFFFF;
  acamCENTER = $00000000;
  acamLEFT = $00000001;

// Constants for enum AcamColor
type
  AcamColor = TOleEnum;
const
  acamBLACK = $00000000;
  acamDARK_BLUE = $00000001;
  acamDARK_GREEN = $00000002;
  acamDARK_CYAN = $00000003;
  acamDARK_RED = $00000004;
  acamDARK_MAGENTA = $00000005;
  acamBROWN = $00000006;
  acamLIGHT_GREY = $00000007;
  acamDARK_GREY = $00000008;
  acamBLUE = $00000009;
  acamGREEN = $0000000A;
  acamCYAN = $0000000B;
  acamRED = $0000000C;
  acamMAGENTA = $0000000D;
  acamYELLOW = $0000000E;
  acamWHITE = $0000000F;

// Constants for enum AcamLineType
type
  AcamLineType = TOleEnum;
const
  acamLineCONT = $00000000;
  acamLineDASH = $00000001;
  acamLineDOT = $00000002;
  acamLineDASHDOT = $00000003;
  acamLineCENTER = $00000004;
  acamLinePHANTOM = $00000005;

// Constants for enum AcamCadType
type
  AcamCadType = TOleEnum;
const
  acamDXF = $00000002;
  acamDWG = $00000003;
  acamIGES = $00000004;
  acamCADL = $00000005;
  acamVDA = $00000006;
  acamANVIL = $00000007;
  acamXYZ = $00000008;
  acamSTL = $00000009;
  acamCADFILE = $000003E7;

// Constants for enum AcamDrillType
type
  AcamDrillType = TOleEnum;
const
  acamDRILL = $00000000;
  acamPECK = $00000001;
  acamTAP = $00000002;
  acamBORE = $00000003;
  acamCHAMFER = $00000004;

// Constants for enum AcamHoles
type
  AcamHoles = TOleEnum;
const
  acamHolesCIRCLES = $00000000;
  acamHolesCROSSES = $00000001;
  acamHolesMATCH_DRILL = $00000002;
  acamHolesGIVEN_DIA = $00000003;
  acamHolesLINES = $00000005;

// Constants for enum AcamCutHolesType
type
  AcamCutHolesType = TOleEnum;
const
  acamCutHolesPIERCE = $00000000;
  acamCutHolesCUT_HOLE = $00000001;
  acamCutHolesSPIRAL = $00000002;

// Constants for enum AcamCoolant
type
  AcamCoolant = TOleEnum;
const
  acamCoolNONE = $00000000;
  acamCoolMIST = $00000001;
  acamCoolFLOOD = $00000002;
  acamCoolTOOL = $00000003;

// Constants for enum AcamToolType
type
  AcamToolType = TOleEnum;
const
  acamToolTURNING = $00000000;
  acamToolSQUARE = $00000001;
  acamToolBULL = $00000002;
  acamToolBALL = $00000003;
  acamToolDRILL = $00000004;
  acamToolTAP = $00000005;
  acamToolUSER = $00000006;
  acamToolWHEEL = $00000007;
  acamToolBULL_LOLLIPOP = $00000008;
  acamToolBALL_LOLLIPOP = $00000009;
  acamToolWATER_JET = $0000000A;

// Constants for enum AcamOutNc
type
  AcamOutNc = TOleEnum;
const
  acamOutNcASK = $FFFFFFFF;
  acamOutNcFILE = $00000000;
  acamOutNcMC = $00000001;
  acamOutNcBOTH = $00000002;

// Constants for enum AcamIgesTranslator
type
  AcamIgesTranslator = TOleEnum;
const
  acamIgesASK = $FFFFFFFF;
  acamIgesSTD = $00000000;
  acamIgesADV = $00000001;
  acamIgesVAL = $00000002;
  acamIgesSOLID = $00000003;
  acamIgesSTD_HEAL = $00000008;
  acamIgesADV_HEAL = $00000009;
  acamIgesVAL_HEAL = $0000000A;
  acamIgesSOLID_HEAL = $0000000B;

// Constants for enum AcamComp
type
  AcamComp = TOleEnum;
const
  acamCompTOOLCEN = $00000000;
  acamCompMC = $00000001;
  acamCompBOTH = $00000002;

// Constants for enum AcamCorners
type
  AcamCorners = TOleEnum;
const
  acamCornersROUND = $00000000;
  acamCornersSTRAIGHT = $00000001;
  acamCornersLOOP = $00000002;

// Constants for enum AcamSides
type
  AcamSides = TOleEnum;
const
  acamSidesVERTICAL = $00000000;
  acamSidesSLOPING = $00000001;
  acamSidesPROFILED = $00000002;
  acamSidesPREVIOUS_TOOL_PROFILE = $00000004;
  acamSidesSOLID_FACES = $00000005;

// Constants for enum AcamPocketType
type
  AcamPocketType = TOleEnum;
const
  acamPocketCONTOUR = $00000000;
  acamPocketLINEAR = $00000001;
  acamPocketSPIRAL = $00000002;

// Constants for enum AcamFinalPass
type
  AcamFinalPass = TOleEnum;
const
  acamFinalPassFULL = $00000000;
  acamFinalPassPARTIAL = $00000001;
  acamFinalPassNONE = $00000002;

// Constants for enum AcamStartPocket
type
  AcamStartPocket = TOleEnum;
const
  acamStartINSIDE = $00000000;
  acamStartOUTSIDE = $00000001;

// Constants for enum AcamMenuLocation
type
  AcamMenuLocation = TOleEnum;
const
  acamMenuADDINS = $00000000;
  acamMenuFILE = $00000001;
  acamMenuEDIT = $00000002;
  acamMenuVIEW = $00000003;
  acamMenuGEO = $00000004;
  acamMenu3D = $00000005;
  acamMenuUTILS = $00000006;
  acamMenuCAD = $00000007;
  acamMenuMACHINE = $00000008;
  acamMenuHELP = $00000009;
  acamMenu3DDIG = $00000032;
  acamMenuSPECIALGEO = $00000033;
  acamMenuSPECIALFUN = $00000034;
  acamMenuNEW = $00000064;
  acamMenuUTILS_NEST = $000000C8;
  acamMenuUTILS_INFO = $000000C9;
  acamMenuMACHINE_SETUP = $0000012C;
  acamMenuMACHINE_OPS = $0000012D;
  acamMenuMACHINE_3D = $0000012E;
  acamMenuMACHINE_EDIT = $0000012F;
  acamMenuMACHINE_OPLIST_MANAGER = $00000130;
  acamMenuMACHINE_LEAD_IN_OUT = $00000131;
  acamMenuFILE_OPEN = $00000190;
  acamMenuFILE_INSERT = $00000191;
  acamMenuFILE_SAVE = $00000192;
  acamMenuFILE_INPUT = $00000193;
  acamMenuFILE_OUTPUT = $00000194;
  acamMenuFILE_POST = $00000195;
  acamMenuFILE_CONFIGURE = $00000196;
  acamMenuVIEW_SIMULATION1 = $000001F4;
  acamMenuVIEW_SIMULATION2 = $000001F5;
  acamMenuVIEW_SIMULATION3 = $000001F6;
  acamMenuVIEW_SIMULATION4 = $000001F7;
  acamMenuVIEW_SIMULATION5 = $000001F8;
  acamMenuVIEW_SIMULATION6 = $000001F9;

// Constants for enum AcamTagAction
type
  AcamTagAction = TOleEnum;
const
  acamTagBREAK_GEO = $00000000;
  acamTagCUT_TAG = $00000001;
  acamTagLEAVE_TAG = $00000002;

// Constants for enum AcamAutoToolSide
type
  AcamAutoToolSide = TOleEnum;
const
  acamToolSideCUT = $00000000;
  acamToolSidePOCKET = $00000001;

// Constants for enum AcamPathType
type
  AcamPathType = TOleEnum;
const
  acamPathGEOMETRY = $00000001;
  acamPathROUGH = $00000002;
  acamPathFINISH = $00000004;
  acamPathDUMMY = $00000005;
  acamPathCLAMP = $00000006;
  acamPathCONSTRUCTION = $00000008;
  acamPathSOURCE = $00000010;

// Constants for enum AcamResult
type
  AcamResult = TOleEnum;
const
  acamResultTRUE = $00000001;
  acamResultFALSE = $00000000;
  acamResultUNKNOWN = $FFFFFFFF;

// Constants for enum AcamFloat
type
  AcamFloat = TOleEnum;
const
  acamFloatANY = $00000000;
  acamFloatNON_NEG = $00000001;
  acamFloatPOSITIVE = $00000002;
  acamFloatNON_ZERO = $00000004;

// Constants for enum AcamUser
type
  AcamUser = TOleEnum;
const
  acamUserSELECT = $00000000;
  acamUserESCAPE = $00000001;
  acamUserABORT = $00000002;

// Constants for enum AcamFileType
type
  AcamFileType = TOleEnum;
const
  acamFileTypeDRAWING = $00000000;
  acamFileTypeNC = $00000001;
  acamFileTypeTOOL = $00000003;
  acamFileTypeFONT = $00000004;
  acamFileTypePOST = $00000005;

// Constants for enum AcamFileAction
type
  AcamFileAction = TOleEnum;
const
  acamFileActionOPEN = $00000001;
  acamFileActionSAVE = $00000002;

// Constants for enum AcamRoughType
type
  AcamRoughType = TOleEnum;
const
  acamRoughDIAMETER = $00000000;
  acamRoughFACE = $00000001;
  acamRoughCONTOUR = $00000002;

// Constants for enum AcamTurnPocketType
type
  AcamTurnPocketType = TOleEnum;
const
  acamPocketDIAMETER = $00000000;
  acamPocketFACE = $00000001;

// Constants for enum AcamMoveType
type
  AcamMoveType = TOleEnum;
const
  acamMoveRAPID = $00000000;
  acamMoveFEED = $00000001;

// Constants for enum AcamAutoLeadType
type
  AcamAutoLeadType = TOleEnum;
const
  acamAutoLeadPERPENDICULAR = $00000000;
  acamAutoLeadTANGENTIAL = $00000001;
  acamAutoLeadNONE = $00000002;
  acamAutoLeadANGLE = $00000003;

// Constants for enum AcamFoulAction
type
  AcamFoulAction = TOleEnum;
const
  acamFoulActionABORT = $00000000;
  acamFoulActionSTOP = $00000001;
  acamFoulActionCONTINUE = $00000002;

// Constants for enum AcamGrooveType
type
  AcamGrooveType = TOleEnum;
const
  acamGrooveDIAMETER = $00000000;
  acamGrooveFACE = $00000001;

// Constants for enum AcamGrooveProcess
type
  AcamGrooveProcess = TOleEnum;
const
  acamGrooveROUGH_ = $00000000;
  acamGrooveFINISH = $00000001;
  acamGrooveROUGHANDFINISH = $00000002;
  acamGrooveSINGLECUT = $00000003;

// Constants for enum AcamLatheSpeed
type
  AcamLatheSpeed = TOleEnum;
const
  acamSpeedSURFACE = $00000000;
  acamSpeedSPINDLE = $00000001;

// Constants for enum AcamLatheFeed
type
  AcamLatheFeed = TOleEnum;
const
  acamFeedPER_REV = $00000000;
  acamFeedPER_MIN = $00000001;

// Constants for enum AcamOpRenumberAction
type
  AcamOpRenumberAction = TOleEnum;
const
  acamOpADD_TO_OPERATION = $00000000;
  acamOpINSERT_IN_FRONT = $00000001;

// Constants for enum AcamLeadType
type
  AcamLeadType = TOleEnum;
const
  acamLeadLINE = $00000000;
  acamLeadARC = $00000001;
  acamLeadBOTH = $00000002;
  acamLeadNONE = $00000003;
  acamLeadNO_CHANGE = $00000004;
  acamLeadBOTH_NOT_TANGENTIAL = $0000000A;

// Constants for enum AcamLevel
type
  AcamLevel = TOleEnum;
const
  acamLevelBASIC = $00000001;
  acamLevelSTANDARD = $00000002;
  acamLevelADVANCED = $00000003;
  acamLevelADVANCED3D3AXIS = $00000004;
  acamLevelADVANCED3D5AXIS = $00000005;
  acamLevelVIEWPLUS = $00000006;
  acamLevelPROUTAPS = $00000007;
  acamLevelOEM5AXIS = $00000008;
  acamLevelEXPRESS = $00000009;
  acamLevelCHINACAM = $0000000A;
  acamLevelFelder3Axis = $0000000B;
  acamLevelFelder4Axis = $0000000C;
  acamLevelFelder5Axis = $0000000D;
  acamLevelCORE = $0000000E;

// Constants for enum AcamPartOffMethod
type
  AcamPartOffMethod = TOleEnum;
const
  acamPartOffSINGLE_CUT = $00000000;
  acamPartOffREDUCE_FEED = $00000001;
  acamPartOffCHAMFER = $00000002;

// Constants for enum AcamJustifyType
type
  AcamJustifyType = TOleEnum;
const
  acamJustifyLEFT = $00000000;
  acamJustifyCENTER = $00000001;
  acamJustifyRIGHT = $00000002;
  acamJustifySCALED = $00000003;

// Constants for enum AcamEngraveType
type
  AcamEngraveType = TOleEnum;
const
  acamEngraveGEOMETRIES = $00000000;
  acamEngraveGUIDE_LINES_APPROX = $00000001;
  acamEngraveGUIDE_LINES_EXACT = $00000002;
  acamEngraveSIMPLE_EXACT = $00000003;

// Constants for enum AcamToolAngleType
type
  AcamToolAngleType = TOleEnum;
const
  acamToolAngleSURFACE_NORMAL = $00000000;
  acamToolAnglePERP_TO_PATH = $00000001;
  acamToolAnglePERP_TO_XY = $00000002;
  acamToolAnglePARALLEL_TO_SURFACE = $00000003;
  acamToolAngleSET_ANGLES = $00000004;
  acamToolAngleSET_VECTOR = $00000005;
  acamToolAngleANGLE_TO_SURFACE_NORMAL = $00000006;

// Constants for enum AcamDimTextPos
type
  AcamDimTextPos = TOleEnum;
const
  acamDimCENTER = $00000000;
  acamDimABOVE_LINE = $00000001;

// Constants for enum AcamDimTextAlign
type
  AcamDimTextAlign = TOleEnum;
const
  acamDimALIGNED = $00000000;
  acamDimHORIZONTAL = $00000001;

// Constants for enum AcamDimTolerance
type
  AcamDimTolerance = TOleEnum;
const
  acamDimTolNONE = $00000000;
  acamDimTolPLUS_MINUS = $00000001;
  acamDimTolPLUS_PLUS = $00000002;
  acamDimTolMINUS_MINUS = $00000003;
  acamDimTolMAX_MIN = $00000004;

// Constants for enum AcamTagType
type
  AcamTagType = TOleEnum;
const
  acamTagFLAT = $00000000;
  acamTagRAMP = $00000001;
  acamTagCOMBINED = $00000002;

// Constants for enum AcamDirectInputLocation
type
  AcamDirectInputLocation = TOleEnum;
const
  acamBEFORE_PATH = $00000001;
  acamAFTER_PATH_BEFORE_RAPID_UP = $00000002;
  acamBEFORE_ELEMENT = $00000004;
  acamAFTER_ELEMENT = $00000008;
  acamAT_START_OF_ELEMENT = $00000010;
  acamAT_END_OF_ELEMENT = $00000020;
  acamAFTER_PATH_AFTER_RAPID_UP = $00000040;

// Constants for enum AcamOrient
type
  AcamOrient = TOleEnum;
const
  acamOrientPORTRAIT = $00000000;
  acamOrientLANDSCAPE = $00000001;

// Constants for enum AcamSplineEvaluate
type
  AcamSplineEvaluate = TOleEnum;
const
  acamEvaluateCOORDS = $00000000;
  acamEvaluateCOORDS_AND_NORMAL = $00000001;
  acamEvaluateALL = $00000002;

// Constants for enum AcamUnits
type
  AcamUnits = TOleEnum;
const
  acamUnitsMETRIC = $00000000;
  acamUnitsINCH = $00000001;

// Constants for enum AcamWindowState
type
  AcamWindowState = TOleEnum;
const
  acamWindowStateNormal = $00000000;
  acamWindowStateMaximize = $00000001;
  acamWindowStateMinimize = $00000002;

// Constants for enum AcamFacetType
type
  AcamFacetType = TOleEnum;
const
  acamFacetSHADING = $00000000;
  acamFacetMACHINING = $00000001;

// Constants for enum AcamProjectDirection
type
  AcamProjectDirection = TOleEnum;
const
  acamProjectDirectionNORMAL_TO_OLD_PLANE = $00000000;
  acamProjectDirectionNORMAL_TO_NEW_PLANE = $00000001;

// Constants for enum AcamAxis
type
  AcamAxis = TOleEnum;
const
  acamAxis3 = $00000000;
  acamAxis4XZ = $00000001;
  acamAxis4YZ = $00000002;
  acamAxis5 = $00000003;
  acamAxis3HELICAL = $00000004;
  acamAxis4XY = $00000005;
  acamAxis3LOCAL = $00000006;
  acamAxis4XY90 = $00000007;

// Constants for enum AcamProjectToolAngle
type
  AcamProjectToolAngle = TOleEnum;
const
  acamProjectToolAnglePROJECTION = $00000000;
  acamProjectToolAngleSURFACE_NORMAL = $00000001;

// Constants for enum AcamProjectPoint
type
  AcamProjectPoint = TOleEnum;
const
  acamProjectTOOL_TIP = $00000000;
  acamProjectCONTACT_POINT = $00000001;

// Constants for enum AcamSurfaceMCAction
type
  AcamSurfaceMCAction = TOleEnum;
const
  acamSurfaceMCActionMCSURFACES = $00000000;
  acamSurfaceMCActionTOOLSIDE = $00000001;
  acamSurfaceMCActionROUGHING = $00000002;
  acamSurfaceMCActionINTERSECTION = $00000003;

// Constants for enum AcamSideToolAxis
type
  AcamSideToolAxis = TOleEnum;
const
  acamToolAxisPERP_TO_PICKED_EDGE = $00000000;
  acamToolAxisPERP_TO_OTHER_EDGE = $00000001;
  acamToolAxisPARALLEL_TO_PARM_LINES = $00000002;

// Constants for enum AcamSurfaceMCMethod
type
  AcamSurfaceMCMethod = TOleEnum;
const
  acamSurfaceMCPARAMETER_LINES = $00000000;
  acamSurfaceMCZ_CONTOURS = $00000001;
  acamSurfaceMCXY = $00000002;
  acamSurfaceMCPROJECTED_CONTOURS = $00000003;
  acamSurfaceMCRADIAL = $00000004;
  acamSurfaceMCSPIRAL = $00000005;
  acamSurfaceMCREST_MACHINING = $00000006;
  acamSurfaceMCSINGLE_DRIVE_CURVE = $00000007;
  acamSurfaceMCDRIVE_CURVES = $00000007;
  acamSurfaceMCPARALLEL_SHALLOWSLOPES = $00000008;
  acamSurfaceMCZ_CONTOURS_STEEPSLOPES = $00000009;
  acamSurfaceMCFLAT_AREA_OFFSET = $0000000A;
  acamSurfaceMCPARALLEL_STEEPSLOPES = $0000000B;
  acamSurfaceMCHELICAL_Z = $00000010;
  acamSurfaceMCZ_CONTOURS_AND_FLAT_AREA_OFFSET = $00000011;
  acamSurfaceMCCYLINDRICAL_PARALLEL = $00000012;

// Constants for enum AcamSelectFlags
type
  AcamSelectFlags = TOleEnum;
const
  acamSelectSPLINES = $10000000;
  acamSelectSURFACES = $00200000;
  acamSelectTEXT = $00000040;
  acamConvertTEXT = $00002000;
  acamSelectDRAW_SELECTED = $00000002;
  acamSelectDONT_CHANGE_WP = $04000000;
  acamSelectSELECT_ANY_WP = $08000000;
  acamSelectONE_SELECTION = $00000001;
  acamSelectALLOW_CONSTRUCTION = $00000004;

// Constants for enum AcamSelectExtraFlags
type
  AcamSelectExtraFlags = TOleEnum;
const
  acamSelectSOLIDS = $00000008;
  acamSelectOBJECT_CALLING_ADDIN_ONLY = $00000010;
  acamSelectALL_MEANS_ALL = $00000040;
  acamSelectNO_WINDOW = $00000080;
  acamSelectNO_TURNING_PATHS = $00000400;
  acamSelectMUST_BE_OBJECT = $00000800;
  acamSelectGEOMETRY_PATHS = $00004000;
  acamSelectTOOL_PATHS = $00080000;

// Constants for enum AcamSurfaceMCZOrder
type
  AcamSurfaceMCZOrder = TOleEnum;
const
  acamSurfaceMCZOrderZONE = $00000000;
  acamSurfaceMCZOrderDEPTH = $00000001;

// Constants for enum AcamRestMCType
type
  AcamRestMCType = TOleEnum;
const
  acamRestMCPARALLEL_TO_CORNERS = $00000000;
  acamRestMCACROSS_CORNERS = $00000001;
  acamRestMCPENCIL_TRACING = $00000002;
  acamRestMCAUTO_PARALLEL_OR_ACROSS = $00000003;

// Constants for enum AcamSurfaceMillingType
type
  AcamSurfaceMillingType = TOleEnum;
const
  acamMillingCLIMB = $00000000;
  acamMillingCONVENTIONAL = $00000001;

// Constants for enum AcamRubberBandType
type
  AcamRubberBandType = TOleEnum;
const
  AcamRubberBandLINE = $00000001;
  AcamRubberBandARC_CENTER = $00000002;
  AcamRubberBandARC_VECTOR = $00000003;
  AcamRubberBand2LINES = $00000004;
  AcamRubberBandRECTANGLE = $00000005;
  AcamRubberBandCIRCLE = $00000006;
  AcamRubberBandARC_3POINTS = $00000007;
  AcamRubberBandARC_2POINTS_CENTER = $00000008;

// Constants for enum AcamHatchStyle
type
  AcamHatchStyle = TOleEnum;
const
  acamHatchSingle = $00000000;
  acamHatchDouble = $00000001;

// Constants for enum AcamEndFaceMethod
type
  AcamEndFaceMethod = TOleEnum;
const
  acamEndFaceMethodCAXIS = $00000000;
  acamEndFaceMethodYAXIS = $00000001;

// Constants for enum AcamWindow
type
  AcamWindow = TOleEnum;
const
  acamWindowANY = $00000000;
  acamWindowISO = $00000001;
  acamWindowXZ = $00000002;
  acamWindowXY = $00000003;
  acamWindowYZ = $00000004;
  acamWindowLATHE_END = $00000002;
  acamWindowLATHE_RZ = $00000003;

// Constants for enum AcamSnap
type
  AcamSnap = TOleEnum;
const
  acamSnapNONE = $00000000;
  acamSnapEND = $00000001;
  acamSnapMID = $00000002;
  acamSnapCENTER = $00000004;
  acamSnapORTHO = $00000008;
  acamSnapINTERSECTION = $00000010;
  acamSnapTANGENT = $00000020;
  acamSnapPERP = $00000040;
  acamSnapPARALLEL = $00000080;
  acamSnapQUADRANT = $00000100;
  acamSnapPATH_END = $00000200;
  acamSnapPATH_MID = $00000400;
  acamSnapAUTO = $00001000;
  acamSnapGRID = $00002000;
  acamSnapCLOSEST = $20000000;
  acamSnapTOLERANCE = $40000000;

// Constants for enum AcamCommand
type
  AcamCommand = TOleEnum;
const
  acamCmdFILE_NEW = $0000816B;
  acamCmdFILE_OPEN = $0000E101;
  acamCmdFILE_BUTTONBAR = $0000807B;
  acamCmdFILE_SAVE = $0000816C;
  acamCmdFILE_SAVE_AS = $0000816D;
  acamCmdFILE_INSERT = $0000816E;
  acamCmdFILE_INPUTNC = $000080F7;
  acamCmdFILE_INPUTCAD = $000080F8;
  acamCmdFILE_OUTPUTNC = $000080F9;
  acamCmdFILE_OUTPUTCAD = $000080FA;
  acamCmdFILE_POST = $0000805D;
  acamCmdFILE_LIST = $0000805E;
  acamCmdFILE_CLEAR = $0000805F;
  acamCmdFILE_CONF_BARS = $00008238;
  acamCmdFILE_CONF_SETTINGS = $00008239;
  acamCmdFILE_CONF_FILE = $0000823A;
  acamCmdFILE_SET_DEFAULT_POST = $000082C8;
  acamCmdFILE_TEXTFONTS_NEW = $000080A2;
  acamCmdFILE_TEXTFONTS_LOAD = $000080A3;
  acamCmdFILE_TEXTFONTS_SAVE = $000080A4;
  acamCmdFILE_PARAMETRIC_MACRO = $00008062;
  acamCmdFILE_PRINT = $0000E107;
  acamCmdFILE_PRINT_PREVIEW = $0000E109;
  acamCmdFILE_MRU_FILE = $0000E110;
  acamCmdFILE_EXIT = $0000E141;
  acamCmdHELP_CONTENTS = $0000E142;
  acamCmdHELP_ABOUT = $0000E140;
  acamCmdVIEW_BUTTONBAR = $0000807C;
  acamCmdVIEW_ZOOMALL = $00008003;
  acamCmdVIEW_ZOOMWINDOW = $00008004;
  acamCmdVIEW_ZOOMPREVIOUS = $00008054;
  acamCmdVIEW_ZOOMOUT = $00008055;
  acamCmdVIEW_ZOOMIN = $00008175;
  acamCmdVIEW_ZOOMLIMITS = $00008056;
  acamCmdVIEW_PAN = $00008005;
  acamCmdVIEW_REDRAW = $00008006;
  acamCmdVIEW_GHOSTTOOLS = $0000800A;
  acamCmdVIEW_SHOWTOOLS = $0000805A;
  acamCmdVIEW_MATERIALCUT = $0000800B;
  acamCmdVIEW_MATERIAL_THROUGHCUT = $0000800D;
  acamCmdVIEW_SINGLESTEP = $00008057;
  acamCmdVIEW_DRAWRAPIDS = $00008403;
  acamCmdVIEW_DRAW_GEO_RAPIDS = $00008402;
  acamCmdVIEW_DRAW_TP_RAPIDS = $00008403;
  acamCmdVIEW_WHITE_RAPIDS = $000082DF;
  acamCmdVIEW_WHITE_MANAGED_RAPIDS = $00008458;
  acamCmdVIEW_SHOWBREAKS = $00008059;
  acamCmdVIEW_USERCODE = $000082C0;
  acamCmdVIEW_SHOW_TOOL_ANGLES = $000082BB;
  acamCmdVIEW_3DVIEWS = $00008078;
  acamCmdVIEW_STD_SIMULATION = $000082CB;
  acamCmdVIEW_ADV_SIMULATION = $000082CC;
  acamCmdVIEW_VERIFICATION = $000082CD;
  acamCmdVIEW_SETLIMITS = $0000810B;
  acamCmdVIEW_BACKGROUNDCOLOUR = $0000806D;
  acamCmdVIEW_QUICK_SHADING = $00008180;
  acamCmdVIEW_ADV_SHADING = $00008180;
  acamCmdVIEW_BOTHSIDES = $00008109;
  acamCmdVIEW_SYNCPTS = $0000810A;
  acamCmdVIEW_SHOWBEAM = $0000816F;
  acamCmdVIEW_OPTIONS_BUTTON = $00008247;
  acamCmdGEOMETRY_BUTTONBAR1 = $0000806F;
  acamCmdGEOMETRY_BUTTONBAR2 = $0000807D;
  acamCmdGEOMETRY_POINT = $0000802E;
  acamCmdGEOMETRY_KNOWNARC = $0000802F;
  acamCmdGEOMETRY_LINETOLINE = $00008039;
  acamCmdGEOMETRY_LL_CHAMFER = $0000807A;
  acamCmdGEOMETRY_LINETOARC = $00008031;
  acamCmdGEOMETRY_ARCTOLINE = $00008032;
  acamCmdGEOMETRY_ARCTOARC = $00008033;
  acamCmdGEOMETRY_DELETELAST = $00008036;
  acamCmdGEOMETRY_FINISH = $00008034;
  acamCmdGEOMETRY_CLOSE = $00008035;
  acamCmdGEOMETRY_EDITLISTGEOMETRY = $00008064;
  acamCmdGEOMETRY_CONS = $00008037;
  acamCmdGEOMETRY_LINE = $00008010;
  acamCmdGEOMETRY_ARC = $0000808A;
  acamCmdGEOMETRY_ARC_2P_C = $00008017;
  acamCmdGEOMETRY_ARC_2P_R = $00008013;
  acamCmdGEOMETRY_ARC_3P = $00008012;
  acamCmdGEOMETRY_ARC_START = $00008016;
  acamCmdGEOMETRY_ARC_TAN = $00008015;
  acamCmdGEOMETRY_RECTANGLE = $00008081;
  acamCmdGEOMETRY_POLYGON = $0000808E;
  acamCmdGEOMETRY_ELLIPSE = $0000808D;
  acamCmdGEOMETRY_INVOLUTE = $000080EE;
  acamCmdGEOMETRY_BOLTHOLECIRCLE = $00008088;
  acamCmdGEOMETRY_SLOT = $000080EF;
  acamCmdGEOMETRY_SLOTSORHOLES = $00008127;
  acamCmdGEOMETRY_EQUISPACE = $00008133;
  acamCmdGEOMETRY_ENCLOSERECT = $00008164;
  acamCmdGEOMETRY_CIRCLE = $0000808B;
  acamCmdGEOMETRY_DIGITISE = $00008132;
  acamCmdGEOMETRY_SPLINES_BUTTON = $00008245;
  acamCmdGEOMETRY_SPLINES_CREATE = $000080E9;
  acamCmdGEOMETRY_SPLINES_EDIT = $000080EA;
  acamCmdGEOMETRY_SPLINES_ORDER = $000080EB;
  acamCmdGEOMETRY_SPLINES_REVERSE = $000080EC;
  acamCmdGEOMETRY_SPLINES_CONVERT = $000080ED;
  acamCmdGEOMETRY_CIRCLE_CENTREDIAMETER = $0000803A;
  acamCmdGEOMETRY_CIRCLE_CENTRERADIUS = $0000803B;
  acamCmdGEOMETRY_CIRCLE_CENTREPOINT = $0000803C;
  acamCmdGEOMETRY_CIRCLE_2POINTS = $0000803D;
  acamCmdGEOMETRY_CIRCLE_3POINTS = $0000803E;
  acamCmdGEOMETRY_CIRCLE_TAN_RAD_NOT = $0000803F;
  acamCmdGEOMETRY_CIRCLE_TAN_RAD_KNOWN = $00008040;
  acamCmdGEOMETRY_TEXT = $0000809C;
  acamCmdGEOMETRY_3DPOLYLINE = $000080FD;
  acamCmdGEOMETRY_3DSURFACES = $000080FE;
  acamCmdWP_BUTTONBAR = $00008231;
  acamCmd3D_BUTTONBAR = $00008163;
  acamCmd3D_SETWORKVOLUME = $0000809D;
  acamCmd3D_WP_SLICE = $000080A6;
  acamCmd3D_WP_2LINES = $000080A7;
  acamCmd3D_WP_EXISTING = $000080A8;
  acamCmd3D_WP_PARALLEL = $000080A9;
  acamCmd3D_WP_REVERSE = $00008173;
  acamCmd3D_WP_NEW_ORIGIN = $00008191;
  acamCmd3D_WP_NAME = $00008192;
  acamCmd3D_WP_2AXISTURNING = $0000810D;
  acamCmd3D_WP_DEVELOPEDSIDEVIEW = $0000810E;
  acamCmd3D_SETWORKPLANEORIGIN = $0000809F;
  acamCmd3D_CANCELWORKPLANE = $000080A1;
  acamCmd3D_WORKPLANE_PROPS = $00008193;
  acamCmd3D_FIX_WP = $000082CA;
  acamCmd3D_SETMATERIALSIZE = $000080A0;
  acamCmd3D_SELECTPART = $0000810C;
  acamCmdUTILS_ORTHO_CMD = $0000808F;
  acamCmdUTILS_SNAP_CMD = $00008090;
  acamCmdUTILS_BUTTONBAR = $000080F3;
  acamCmdUTILS_DISTANCEANGLE = $00008070;
  acamCmdUTILS_REPORTCOORD = $00008071;
  acamCmdUTILS_RADIUSOF = $00008074;
  acamCmdUTILS_ENDPOINTOF = $0000801D;
  acamCmdUTILS_MIDPOINTOF = $0000801E;
  acamCmdUTILS_ARCCENTREOF = $0000801F;
  acamCmdUTILS_INTERSECTIONOF = $00008020;
  acamCmdUTILS_TANGENTTO = $00008021;
  acamCmdUTILS_PERPENDICULARTO = $00008022;
  acamCmdUTILS_PARALLELTO = $00008023;
  acamCmdUTILS_QUADRANT = $00008165;
  acamCmdUTILS_SETSNAPORTHO = $0000801A;
  acamCmdUTILS_SNAP_AUTO = $000082DE;
  acamCmdUTILS_NEST_BUTTON = $00008068;
  acamCmdUTILS_NEST_PARTS = $00008069;
  acamCmdUTILS_AREA_INDIVIDUAL = $000080AF;
  acamCmdUTILS_AREA_NESTEDSHEET = $000080B0;
  acamCmdUTILS_FOLDUNFOLD = $00008107;
  acamCmdUTILS_DEVELOPTOFLAT = $00008108;
  acamCmdUTILS_POINTSTOLINESARCS = $000080B5;
  acamCmdUTILS_AUTOCLOSE = $000080B4;
  acamCmdUTILS_BRIDGE = $000080B6;
  acamCmdUTILS_LINK_CIRCLES = $000080B7;
  acamCmdUTILS_SAMEAS_END = $0000812A;
  acamCmdUTILS_SAMEAS_MID = $0000812B;
  acamCmdUTILS_SAMEAS_CEN = $0000812C;
  acamCmdUTILS_SAMEAS_INT = $0000812D;
  acamCmdUTILS_AREA_BUTTON = $00008246;
  acamCmdUTILS_VBA_MACROS = $000082BE;
  acamCmdUTILS_NEW_VBA_PROJECT = $000082BC;
  acamCmdUTILS_OPEN_VBA_PROJECT = $000082BD;
  acamCmdUTILS_VBA_IDE = $000082B9;
  acamCmdUTILS_VBA_APIHELP = $0000825E;
  acamCmdUTILS_ADDINS = $00008261;
  acamCmdEDIT_BUTTONBAR = $0000807E;
  acamCmdEDIT_UNDO = $0000E12B;
  acamCmdEDIT_REDO = $0000E12C;
  acamCmdEDIT_DELETE = $0000800F;
  acamCmdEDIT_STARTPOINT = $00008041;
  acamCmdEDIT_FIRST = $00008042;
  acamCmdEDIT_ORDER = $00008043;
  acamCmdEDIT_MOVE = $00008044;
  acamCmdEDIT_COPY = $0000E122;
  acamCmdEDIT_REPEAT = $0000E128;
  acamCmdEDIT_ROTATE = $00008047;
  acamCmdEDIT_ARRAY = $00008048;
  acamCmdEDIT_MIRROR = $00008049;
  acamCmdEDIT_SCALE = $0000804A;
  acamCmdEDIT_STRETCH = $000082B4;
  acamCmdEDIT_SKEW = $000082E1;
  acamCmdEDIT_BREAK = $0000804B;
  acamCmdEDIT_TRIM = $00008162;
  acamCmdEDIT_EXPLODE = $00008174;
  acamCmdEDIT_JOIN = $0000804C;
  acamCmdEDIT_EXTEND = $0000804D;
  acamCmdEDIT_FILLET = $0000804E;
  acamCmdEDIT_CHAMFER = $0000804F;
  acamCmdEDIT_OFFSET = $00008050;
  acamCmdEDIT_CHANGE = $00008051;
  acamCmdEDIT_GROUP = $00008052;
  acamCmdEDIT_UNGROUP = $00008053;
  acamCmdEDIT_TEXT_EDIT = $000082DB;
  acamCmdCAD_BUTTONBAR = $00008080;
  acamCmdCAD_DIMENSIONS = $00008009;
  acamCmdCAD_HATCH = $00008082;
  acamCmdCAD_MAGNIFY = $00008083;
  acamCmdCAD_USER_LAYERS = $00008084;
  acamCmdCAD_APS_LAYERS = $00008085;
  acamCmdCAD_SET_LINE_TYPE = $00008086;
  acamCmdCAD_EDIT_LINE_TYPE = $00008087;
  acamCmdCAD_MOVE_DIMENSION = $00008065;
  acamCmdCAD_HIDE_PARTS = $00008066;
  acamCmdCAD_SHOW_ALL = $00008067;
  acamCmdMACHINE_BUTTONBAR = $0000807F;
  acamCmdMACHINE_SELECT_MATERIAL = $0000806C;
  acamCmdMACHINE_SELECT_TOOL = $0000800C;
  acamCmdMACHINE_UPDATE_TOOLS = $0000845C;
  acamCmdMACHINE_TOOL_DIRECTIONS = $00008008;
  acamCmdMACHINE_ROUGHORFINISH = $0000806E;
  acamCmdMACHINE_POCKETING = $00008007;
  acamCmdMACHINE_ENGRAVING = $00008089;
  acamCmdMACHINE_DRILLTAPHOLES = $00008079;
  acamCmdMACHINE_HOLES = $0000818E;
  acamCmdMACHINE_HOLES_BUTTON = $0000824C;
  acamCmdMACHINE_POCKET_HOLES = $0000824B;
  acamCmdMACHINE_SLOWDOWN = $0000818F;
  acamCmdMACHINE_EDITZPOINTBYPOINT = $00008190;
  acamCmdMACHINE_MANUAL = $00008091;
  acamCmdMACHINE_TOOL_LEADINOUT = $00008077;
  acamCmdMACHINE_TAGS = $00008092;
  acamCmdMACHINE_REMOVE_TAGS = $00008093;
  acamCmdMACHINE_EDIT_RAPIDS = $00008098;
  acamCmdMACHINE_EDIT_TOOLPATHS = $00008099;
  acamCmdMACHINE_EDIT_OPERATIONS = $0000809A;
  acamCmdMACHINE_TOOL_ANGLE = $000082BA;
  acamCmdMACHINE_EDIT_3D_LEAD = $000082C5;
  acamCmdMACHINE_DEFINE_TOOL = $00008095;
  acamCmdMACHINE_DIRECTINPUT = $000080B2;
  acamCmdMACHINE_PREDEFINED = $000080B1;
  acamCmdMACHINE_USERCYCLE = $000080B3;
  acamCmdMACHINE_TOOLDATA = $00008096;
  acamCmdMACHINE_REGENMC = $000081A2;
  acamCmdMACHINE_SET_TOOLCHANGEPOS = $0000810F;
  acamCmdMACHINE_GOTO_TOOLCHANGEPOS = $00008111;
  acamCmdMACHINE_DEFINE_THREADS = $00008110;
  acamCmdMACHINE_TURNING_FACE = $00008112;
  acamCmdMACHINE_TURNING_ROUGH = $00008113;
  acamCmdMACHINE_TURNING_POCKET = $00008114;
  acamCmdMACHINE_TURNING_FINISH = $00008115;
  acamCmdMACHINE_TURNING_GROOVE = $00008116;
  acamCmdMACHINE_TURNING_THREAD = $00008117;
  acamCmdMACHINE_TURNING_CLDRILL = $00008118;
  acamCmdMACHINE_TURNING_CLTAP = $00008119;
  acamCmdMACHINE_TURNING_MANUAL = $0000811A;
  acamCmdMACHINE_TURNING_PARTOFF = $00008259;
  acamCmdMACHINE_TT_ROUGHING = $0000811B;
  acamCmdMACHINE_TT_FINISHING = $0000811C;
  acamCmdMACHINE_TT_INSERTSYNC = $0000811D;
  acamCmdMACHINE_TT_DELETESYNC = $0000811E;
  acamCmdMACHINE_C_AXIS_BUTTONBAR = $0000812E;
  acamCmdMACHINE_C_ROUGHORFINISH = $00008125;
  acamCmdMACHINE_C_DRILLORTAP = $00008121;
  acamCmdMACHINE_C_POCKETING = $00008126;
  acamCmdMACHINE_C_SET_WORKAREA = $00008123;
  acamCmdMACHINE_C_ROTATE_WORKAREA = $00008124;
  acamCmdMACHINE_POLYLINE = $000082BF;
  acamCmdMACHINE_3D = $00008128;
  acamCmd3D_TOOLSIDE = $000080FF;
  acamCmd3D_BREAKSURFACES = $00008102;
  acamCmd3D_EDIT_SURFACEPOINTS = $00008103;
  acamCmd3D_EDIT_SURFACES_UNTRIM = $000080FB;
  acamCmd3D_EDIT_SURFACES_EXTEND = $00008249;
  acamCmd3D_EDIT_3DPOLYLINE = $00008100;
  acamCmd3D_PROJECT = $00008101;
  acamCmd3D_WRAP = $00008153;
  acamCmd3D_SECTIONS = $00008172;
  acamCmdMACHINE_CUTDIRECTIONS = $00008137;
  acamCmdMACHINE_CUTPATH = $00008135;
  acamCmdMACHINE_CLEARAREA = $00008136;
  acamCmdMACHINE_LEADINOUT = $00008138;
  acamCmdMACHINE_ADJUSTCUTTINGANGLE = $00008134;
  acamCmdMACHINE_SELECT_NOZZLE = $000082C7;
  acamCmdMACHINE_DEFINE_NOZZLE = $000082C6;
  acamCmdMACHINE_BETWEEN_GEOS = $000082C9;
  acamCmdMACHINE_LASER_HOLES = $000082D8;
  acamCmdVIEW_WIRE_SOLID = $00008139;
  acamCmdMACHINE_WIRE_DIRECTIONS = $0000813F;
  acamCmdMACHINE_WIRE_CUT = $0000813A;
  acamCmdMACHINE_WIRE_4AXIS = $0000813B;
  acamCmdMACHINE_WIRE_CONIC = $0000813C;
  acamCmdMACHINE_WIRE_CLEAR = $0000813D;
  acamCmdMACHINE_WIRE_LEADINOUT = $00008140;
  acamCmdMACHINE_WIRE_STOP = $0000813E;
  acamCmdMACHINE_WIRE_REMOVESTOP = $000082C1;
  acamCmdMACHINE_PREPAREGEO = $00008182;
  acamCmdFILE_INPUTDXF_BASIC = $00008141;
  acamCmdMACHINE_DRILLHOLES_BASIC = $00008142;
  acamCmdPUNCH_REVERSE = $0000814D;
  acamCmdREVERSE_TOOLPATH = $0000814D;
  acamCmd3D_PANEL = $0000824D;
  acamCmd3D_PANEL_EDGES = $0000824E;
  acamCmd3D_PANEL_BUTTONBAR = $000082C4;
  acamCmd3D_WPP_TOP = $00008250;
  acamCmd3D_WPP_FRONT = $00008251;
  acamCmd3D_WPP_RIGHT = $00008252;
  acamCmd3D_WPP_BACK = $00008253;
  acamCmd3D_WPP_LEFT = $00008254;
  acamCmdMACHINE_MARBLE_CUT_DISK = $00008255;
  acamCmdMACHINE_MARBLE_CUT_SHAPE = $00008256;
  acamCmdMACHINE_MARBLE_CUT_HOLES = $00008257;
  acamCmdMACHINE_MARBLE_CUT_BEAM = $00008258;
  acamCmdHELP_WEB_HOME = $000082EF;
  acamCmdHELP_WEB_SUPPORT = $000082F0;
  acamCmdMACHINE_3D_SOLID = $000082E7;
  acamCmdMACHINE_POCKET_START_POINTS = $000082F7;
  acamCmdMACHINE_3D_APPROACH = $000082F8;
  acamCmdFILE_CONVERT_STUDENT_DRAWINGS = $000082F6;
  acamCmdMACHINE_ADJUST_FEEDS = $000082F5;
  acamCmdVIEW_TOOLPATH_ARROWS = $000082ED;
  acamCmd3D_SET_GEO_ZLEVELS = $000082F9;
  acamCmdVIEW_PROJECTBAR = $00008311;
  acamCmdVIEW_SHOW_UNDERCUTS = $0000832B;
  acamCmdMACHINE_TURNINGLEADINOUT = $0000832D;
  acamCmdALPHADOOR_MACRO_RECORDER = $0000832E;
  acamCmdAPPLY_STYLE_TO_SET_LAYER = $0000832F;
  acamCmdMACHINE_EDIT_STYLE = $00008330;
  acamCmdMACHINE_MARBLE_CUT_SURFACES = $00008331;
  acamCmdMACHINE_EDIT_5AXIS_TP = $00008333;
  acamCmdMACHINE_APPLY_STYLE_TO_SELECTED_LAYER = $00008336;
  acamCmdMACHINE_APPLY_STYLE_TO_SELECTED_GEOS = $00008337;
  acamCmd3D_EDITSURFACES_MAKE_EDGE = $0000833A;
  acamCmdMACHINE_TOOL_AXIS_CONVERT = $0000833B;
  acamCmd3D_WP_BEST_FIT_PLANE = $0000833C;
  acamCmdMACHINE_DRILLTAPHOLES_AUTOZ = $0000833D;
  acamCmdALPHADOOR_RUN_MACRO = $0000833E;
  acamCmd3D_SELECTBILLET = $0000833F;
  acamCmdVIEW_VIEW_NORMAL_WP = $00008340;
  acamCmd3D_WP_NORMAL_TO_VIEW = $00008341;
  acamCmdVIEW_3DVIEW_XY = $00008344;
  acamCmdVIEW_3DVIEW_ISO = $00008349;
  acamCmdVIEW_3DVIEW_YZ = $0000834D;
  acamCmdVIEW_3DVIEW_XZ = $0000834E;
  acamCmdVIEW_3DVIEWWP = $00008350;
  acamCmdVIEW_SOLID_AS_WIRE = $00008351;
  acamCmdVIEW_FIXTURES_AS_SOLID = $00008352;
  acamCmdVIEW_REFRESH = $00008353;
  acamCmdVIEW_NEW_3DVIEW_XY = $00008354;
  acamCmdVIEW_NEW_3DVIEW_ISO = $00008355;
  acamCmdVIEW_NEW_3DVIEW_YZ = $00008359;
  acamCmdVIEW_NEW_3DVIEW_XZ = $0000835A;
  acamCmdVIEW_NEW_VIEW_NORMAL_WP = $0000835B;
  acamCmdVIEW_HOLDER_AS_WIRE = $0000835D;
  acamCmdVIEW_TOOL_HOLDER = $0000835E;
  acamCmdVIEW_FIX_VIEW = $0000835F;
  acamCmdVIEW_PAGE_LAYERS = $00008360;
  acamCmdVIEW_PAGE_OPS = $00008361;
  acamCmdVIEW_PAGE_WPS = $00008362;
  acamCmdVIEW_PAGE_STYLES = $00008363;
  acamCmdVIEW_SAVE_VIEW = $00008364;
  acamCmdVIEW_TOOL_AS_WIRE = $0000838D;
  acamCmdVIEW_VIEW_FRONT = $0000838E;
  acamCmdVIEW_VIEW_BACK = $0000838F;
  acamCmdVIEW_VIEW_LEFT = $00008390;
  acamCmdVIEW_VIEW_RIGHT = $00008391;
  acamCmdVIEW_VIEW_TOP = $00008392;
  acamCmdVIEW_VIEW_BOTTOM = $00008393;
  acamCmdVIEW_NEW_VIEW_FRONT = $00008394;
  acamCmdVIEW_NEW_VIEW_BACK = $00008395;
  acamCmdVIEW_NEW_VIEW_LEFT = $00008396;
  acamCmdVIEW_NEW_VIEW_RIGHT = $00008397;
  acamCmdVIEW_NEW_VIEW_TOP = $00008398;
  acamCmdVIEW_NEW_VIEW_BOTTOM = $00008399;
  acamCmd3D_LATHE_SETMILLMATSIZE = $0000839D;
  acamCmdVIEW_PART_AS_SOLID = $0000839E;
  acamCmdMACHINE_SET_ELEM_BOUNDARY_TYPE = $0000839F;
  acamCmdMACHINE_POLISHING = $000083A0;
  acamCmdUTILS_OPENVBAPOST = $000083A1;
  acamCmd3D_WP_2AXISTURNING_SUB = $000083A7;
  acamCmdVIEW_PROJECT_BAR_SHOW = $000083A8;
  acamCmdVIEW_PROJECT_BAR_HIDE = $000083A9;
  acamCmdMACHINE_EDITTOOL = $000083AA;
  acamCmdMACHINE_MOVE_CLAMPS = $000083AB;
  acamCmdMACHINE_INIT_CLAMPS = $000083C6;
  acamCmdMACHINE_EDIT_CLAMPS = $000083C9;
  acamCmdMACHINE_DEFINE_CLAMPS = $000083B9;
  acamCmdMACHINE_HOLES_AUTOZ = $000083AC;
  acamCmdMACHINE_POCKET_HOLES_AUTOZ = $000083AD;
  acamCmd3D_SET_SUB_SPINDLE_SHIFT = $000083AE;
  acamCmdMACHINE_APPLY_STYLE_TO_SET_LAYER = $0000832F;
  acamCmdMACHINE_CUT2GEOS = $000083AF;
  acamCmd3D_SET_GEO_ELEMENT_ZLEVELS = $000083B0;
  acamCmdMACHINE_TP_TO_HELICAL_ARCS = $000083B1;
  acamCmdMACHINE_SAW = $000083C5;
  acamCmdVIEW_INCLUDE_ORIGIN = $000083B7;
  acamCmdMACHINE_SET_SAW_ANGLE = $000083C8;
  acamCmdMACHINE_SMOOTH_TOOLPATH = $000083BB;
  acamCmdMACHINE_C_DRILLORTAP_AUTOZ = $00008122;
  acamCmdVIEW_SIMULATION = $000083BD;
  acamCmdVIEW_SOLID_SIMULATION = $000083E3;
  acamCmdVIEW_CLOSE_SOLID_SIMULATION = $000083E5;
  acamCmdFILE_SAVE_PART_AND_MC = $000083F8;
  acamCmdFILE_INSERT_IMAGE = $000083FB;
  acamCmdVIEW_PAGE_SIMULATION = $00008401;
  acamCmdVIEW_SURFACES_LAYER_COL = $000083FA;
  acamCmdVIEW_NEW_VIEW_HORIZ1 = $000083EE;
  acamCmdVIEW_NEW_VIEW_HORIZ2 = $000083EF;
  acamCmdVIEW_VIEW_HORIZ1 = $000083EC;
  acamCmdVIEW_VIEW_HORIZ2 = $000083ED;
  acamCmdMACHINE_OPEN_MACHINE = $000083F2;
  acamCmdMACHINE_SAVE_MACHINE = $000083F1;
  acamCmdMACHINE_CLEAR_MACHINE = $000083F3;
  acamCmdMACHINE_SET_DEFAULT_MC = $000083F6;
  acamCmdMACHINE_RESET_DEFAULT_MC = $000083F7;
  acamCmdMACHINE_CONFIG = $000083E7;
  acamCmdMACHINE_DEFINE_MC_COMPONENT = $000083E8;
  acamCmdMACHINE_SET_TOOL_HOME = $000083EA;
  acamCmdMACHINE_DEFINE_AXES = $000083E9;
  acamCmdMACHINE_SET_SAFE_AREA = $000083F0;
  acamCmdMACHINE_MOVE_PART = $000083F4;
  acamCmdMACHINE_ROTATE_PART = $000083F5;
  acamCmdVIEW_REVERSE_VIEW = $0000840B;
  acamCmdEDIT_GQM_NEW = $0000840E;
  acamCmdEDIT_GQM_EDIT = $0000840F;
  acamCmdEDIT_GQM_RUN = $00008410;
  acamCmd3D_SAW_EXTRACT_EDGE = $00008411;
  acamCmdVIEW_SHOW_RENDER_FEATURE_EXTRACTED_GEO = $00008427;
  acamCmdVIEW_SHOW_RENDER_GEO_WITH_Z_LEVEL = $00008428;
  acamCmdEDIT_TRANSFORM_2D = $0000842B;
  acamCmd3D_SIMPLIFY_STL = $00008432;
  acamCmdVIEW_NEW_SIMNC = $00008404;
  acamCmdMACHINE_CHAMFERING = $0000845D;
  acamCmdFILE_RELOAD_POST = $0000845E;

// Constants for enum AcamTurningMethod
type
  AcamTurningMethod = TOleEnum;
const
  acamTurningFACE = $00000001;
  acamTurningDIAMETER_ROUGH = $00000002;
  acamTurningDIAMETER_POCKET = $00000003;
  acamTurningFINISH = $00000004;
  acamTurningFACE_ROUGH = $00000005;
  acamTurningDIAMETER_GROOVE = $00000006;
  acamTurningFACE_GROOVE = $00000007;
  acamTurningMANUAL = $00000008;
  acamTurningTHREAD = $00000009;
  acamTurningDRILL = $0000000A;
  acamTurningFACE_POCKET = $0000000B;
  acamTurningTAP = $0000000C;
  acamTurningCONTOUR_ROUGH = $0000000D;
  acamTurningPARTOFF = $0000000E;

// Constants for enum AcamButtonBar
type
  AcamButtonBar = TOleEnum;
const
  acamButtonBarFILE = $0000E80C;
  acamButtonBarEDIT = $0000E80F;
  acamButtonBarVIEW = $0000E80D;
  acamButtonBarUTILS = $0000E812;
  acamButtonBarFAST_GEOMETRY = $0000E80B;
  acamButtonBarCAD_GEOMETRY = $0000E80E;
  acamButtonBar3D = $0000E814;
  acamButtonBarCAD = $0000E810;
  acamButtonBarMACHINING = $0000E811;
  acamButtonBarWORKPLANES = $0000E815;
  acamButtonBarCAXIS = $0000E813;
  acamButtonBarUSER1 = $0000E816;
  acamButtonBarPANEL = $0000E817;
  acamButtonBarVIEWS = $0000E81A;
  acamButtonBarVBA = $0000E81B;
  acamButtonBarEDIT_MODE = $0000E81C;
  acamButtonBarMACHINE_CONFIG = $0000E81D;
  acamButtonBarARC = $0000E81E;
  acamButtonBarCIRCLE = $0000E81F;
  acamButtonBarSPLINES = $0000E820;
  acamButtonBarSPECIAL_GEO = $0000E821;
  acamButtonBarDISPLAY_OPTIONS = $0000E822;
  acamButtonBarSIMULATION = $0000E823;
  acamButtonBarSNAPS = $0000E824;
  acamButtonBarCLAMPS = $0000E825;
  acamButtonBarEDIT_MACHINING = $0000E826;
  acamButtonBarSTYLES = $0000E827;
  acamButtonBarUSER_CODE = $0000E828;
  acamButtonBarTWIN_TURRET = $0000E829;
  acamButtonBarTURNING = $0000E82A;
  acamButtonBarGEO_QUERY = $0000E82B;

// Constants for enum AcamRibbonPopup
type
  AcamRibbonPopup = TOleEnum;
const
  AcamRibbonPopupHOME_CONFIGURE = $00008060;
  AcamRibbonPopupHOME_FONTS = $00008061;
  AcamRibbonPopupGEOMETRY_SNAPS = $0000C35C;
  AcamRibbonPopupGEOMETRY_ARC = $0000C353;
  AcamRibbonPopupGEOMETRY_CIRCLE = $0000C355;
  AcamRibbonPopupGEOMETRY_SPECIAL = $0000C376;
  AcamRibbonPopupGEOMETRY_SPLINES = $0000C357;
  AcamRibbonPopupGEOMETRY_FAST = $0000806F;
  AcamRibbonPopupGEOMETRY_SPECIAL_FUNCTIONS = $0000C35E;
  AcamRibbonPopup3D_SELECT_PANEL_EDGE = $0000C359;
  AcamRibbonPopup3D_EDIT_SURFACES = $0000C35A;
  AcamRibbonPopupVIEW_PROJECT_PAGES = $0000C350;
  AcamRibbonPopupVIEW_DISPLAY_OPTIONS = $0000805B;
  AcamRibbonPopupVIEW_NEW_VIEW = $0000C351;
  AcamRibbonPopupMACHINE_CLAMPS = $0000C36F;
  AcamRibbonPopupMACHINE_STYLES = $0000C363;
  AcamRibbonPopupMACHINE_USERDEFINED = $0000C36A;
  AcamRibbonPopupMACHINE_CONFIGURATION = $0000C36E;
  AcamRibbonPopupMACHINE_EDIT_MACHINING = $0000C361;
  AcamRibbonPopupMACHINE_DRILL_HOLES = $0000C362;
  AcamRibbonPopupMACHINE_TURRETS = $0000C367;
  AcamRibbonPopupMACHINE_WATER_JET = $00008447;

// Constants for enum AcamRibbonButtonStyle
type
  AcamRibbonButtonStyle = TOleEnum;
const
  AcamRibbonButtonStyleAutomatic = $00000000;
  AcamRibbonButtonStyleCaption = $00000001;
  AcamRibbonButtonStyleIcon = $00000002;
  AcamRibbonButtonStyleIconAndCaption = $00000003;
  AcamRibbonButtonStyleIconAndCaptionBelow = $00000004;

// Constants for enum AcamLatheTurret
type
  AcamLatheTurret = TOleEnum;
const
  acamTurretABOVE_CL = $00000000;
  acamTurretBELOW_CL = $00000001;

// Constants for enum AcamLatheStation
type
  AcamLatheStation = TOleEnum;
const
  acamStationFRONT = $00000000;
  acamStationBACK = $00000001;

// Constants for enum AcamLineStyle
type
  AcamLineStyle = TOleEnum;
const
  acamLineStyleSOLID = $00000000;
  acamLineStyleDOT = $00000002;

// Constants for enum AcamPocketOrder
type
  AcamPocketOrder = TOleEnum;
const
  acamPocketOrderZONE = $00000000;
  acamPocketOrderDEPTH = $00000001;

// Constants for enum AcamThreadLead
type
  AcamThreadLead = TOleEnum;
const
  acamThreadLeadHORIZONTAL = $00000000;
  acamThreadLeadVERTICAL = $00000001;
  acamThreadLeadTHREADANGLE = $00000002;

// Constants for enum AcamThreadHand
type
  AcamThreadHand = TOleEnum;
const
  acamThreadHandRIGHT = $00000000;
  acamThreadHandLEFT = $00000001;

// Constants for enum AcamThreadCutType
type
  AcamThreadCutType = TOleEnum;
const
  acamThreadCutTypePLUNGE = $00000000;
  acamThreadCutTypeFLANK = $00000001;
  acamThreadCutTypeZIGZAG = $00000002;

// Constants for enum AcamThreadInFeed
type
  AcamThreadInFeed = TOleEnum;
const
  acamThreadInFeedVARIABLE_DEPTH = $00000000;
  acamThreadInFeedCONSTANT_DEPTH = $00000001;

// Constants for enum AcamThreadDirection
type
  AcamThreadDirection = TOleEnum;
const
  acamThreadDirectionAS_LONGEST_LINE = $00000000;
  acamThreadDirectionFOLLOW_PROFILE = $00000001;

// Constants for enum Acam3DApproachMethod
type
  Acam3DApproachMethod = TOleEnum;
const
  acam3DApproachSPIRAL = $00000000;
  acam3DApproachZIGZAG = $00000001;
  acam3DApproachPLUNGE = $00000002;

// Constants for enum Acam3DApproachSlope
type
  Acam3DApproachSlope = TOleEnum;
const
  acam3DApproachANGLE = $00000000;
  acam3DApproachPITCH = $00000001;

// Constants for enum AcamAutoLeadMethod
type
  AcamAutoLeadMethod = TOleEnum;
const
  acamAutoLeadMethodAUTO = $00000000;
  acamAutoLeadMethodAUTO_LINKED = $00000001;

// Constants for enum AcamProcessType
type
  AcamProcessType = TOleEnum;
const
  acamProcessROUGH_FINISH = $00000001;
  acamProcessCONTOUR_POCKET = $00000002;
  acamProcessMANUAL = $00000003;
  acamProcessSPIRAL_POCKET = $00000004;
  acamProcessLINEAR_POCKET = $00000005;
  acamProcessENGRAVE = $0000000A;
  acamProcessMACHINE_SURFACE = $0000000B;
  acamProcessMACHINE_POLYLINE = $0000000C;
  acamProcessCUT_TWO_GEOS = $0000000D;
  acamProcessCUT_WITH_SAW = $0000000E;
  acamProcessDRILL = $00000015;
  acamProcessPECK = $00000016;
  acamProcessTAP = $00000017;
  acamProcessBORE = $00000018;
  acamProcessCHAMFER = $00000019;
  acamProcessJET_PROFILING = $0000001F;
  acamProcessJET_CLEAR_AREA_CONTOUR = $00000020;
  acamProcessJET_CLEAR_AREA_LINEAR = $00000021;
  acamProcessJET_CLEAR_AREA_SPIRAL = $00000022;
  acamProcessJET_CUTHOLES_PIERCE = $00000023;
  acamProcessJET_CUTHOLES_CUT_HOLE = $00000024;
  acamProcessJET_CUTHOLES_SPIRAL = $00000025;

// Constants for enum AcamWireControlPoints
type
  AcamWireControlPoints = TOleEnum;
const
  acamWireControlPointsCONS_OR_POLYLINES = $00000001;
  acamWireControlPointsMATCHING_ELEMENTS = $00000002;
  acamWireControlPointsNONE = $00000003;

// Constants for enum AcamDrawType
type
  AcamDrawType = TOleEnum;
const
  acamDrawTypeNORMAL = $00000000;
  acamDrawTypeSELECTED = $00000001;

// Constants for enum AcamColorIndex
type
  AcamColorIndex = TOleEnum;
const
  acamColorBACKGROUND = $00000010;
  acamColorGEOMETRY = $00000011;
  acamColorCONSTRUCTION = $00000012;
  acamColorACTUAL = $00000013;
  acamColorSELECT = $00000014;
  acamColorOPEN = $00000015;
  acamColorGEO_RAPID = $00000016;
  acamColorCURRENT_CONS = $00000017;
  acamColorCURRENT_GEO = $00000018;
  acamColorSHEET = $00000019;
  acamColorPOLYLINE = $0000001A;
  acamColor2D_SPLINES = $0000001B;
  acamColor3D_SPLINES = $0000001C;
  acamColorDISABLED = $0000001D;
  acamColorBILLET = $0000001E;
  acamColorDIM = $0000001F;
  acamColorTEXT = $00000020;
  acamColorSURFACES = $00000021;
  acamColorAREA_HATCH = $00000022;

// Constants for enum AcamView
type
  AcamView = TOleEnum;
const
  acamViewOTHER = $00000000;
  acamViewXY = $00000001;
  acamViewISO = $00000002;
  acamViewYZ = $00000006;
  acamViewXZ = $00000007;
  acamViewNORMALWP = $00000008;
  acamViewWP = $00000009;
  acamViewFRONT = $0000000A;
  acamViewBACK = $0000000B;
  acamViewLEFT = $0000000C;
  acamViewRIGHT = $0000000D;
  acamViewTOP = $0000000E;
  acamViewBOTTOM = $0000000F;
  acamViewHORIZ1 = $00000010;
  acamViewHORIZ2 = $00000011;

// Constants for enum AcamSTLType
type
  AcamSTLType = TOleEnum;
const
  acamSTLTypeSTL = $00000001;
  acamSTLTypeSURFACES = $00000002;
  acamSTLTypePARASOLID = $00000004;

// Constants for enum AcamPostFeedType
type
  AcamPostFeedType = TOleEnum;
const
  acamPostFeedTypeLINE = $00000001;
  acamPostFeedTypeCWARC = $00000002;
  acamPostFeedTypeCCWARC = $00000003;

// Constants for enum AcamPostRapidType
type
  AcamPostRapidType = TOleEnum;
const
  acamPostRapidTypeXY = $00000014;
  acamPostRapidTypeXYZ = $00000015;
  acamPostRapidTypeCWARC = $00000016;
  acamPostRapidTypeCCWARC = $00000017;
  acamPostRapidTypeZ = $00000019;

// Constants for enum AcamPostMoveType
type
  AcamPostMoveType = TOleEnum;
const
  acamPostMoveTypeC = $00000001;
  acamPostMoveTypeY = $00000002;

// Constants for enum AcamPostDecimalSeparator
type
  AcamPostDecimalSeparator = TOleEnum;
const
  acamPostDecimalSeparatorCOMMA = $00000000;
  acamPostDecimalSeparatorPOINT = $00000001;

// Constants for enum AcamPostLimitArcs
type
  AcamPostLimitArcs = TOleEnum;
const
  acamPostLimitArcsNONE = $00000000;
  acamPostLimitArcsQUAD = $00000001;
  acamPostLimitArcs180 = $00000002;

// Constants for enum AcamPostPlanarArcsAsLines
type
  AcamPostPlanarArcsAsLines = TOleEnum;
const
  acamPostPlanarArcsAsLinesNONE = $00000000;
  acamPostPlanarArcsAsLinesALL = $00000001;
  acamPostPlanarArcsAsLinesALL_EXCEPT_XY = $00000002;
  acamPostPlanarArcsAsLinesALL_EXCEPT_XY_OR_YZ_OR_XZ = $00000003;

// Constants for enum AcamPostLatheAX
type
  AcamPostLatheAX = TOleEnum;
const
  acamPostLatheAXIsRADIUS = $00000000;
  acamPostLatheAXIsDIAMETER = $00000001;

// Constants for enum AcamPostSelectWpToolOrder
type
  AcamPostSelectWpToolOrder = TOleEnum;
const
  acamPostSelectWpToolOrderTOOL_FIRST = $00000000;
  acamPostSelectWpToolOrderWP_FIRST = $00000001;
  acamPostSelectWpToolOrderBOTH = $00000002;

// Constants for enum AcamPostLocalXorYAxis
type
  AcamPostLocalXorYAxis = TOleEnum;
const
  acamPostLocalXorYAxisNONE = $00000000;
  acamPostLocalXorYAxisX_HORIZONTAL_Y_UP = $00000001;
  acamPostLocalXorYAxisY_HORIZONTAL_X_DOWN = $00000002;
  acamPostLocalXorYAxisX_HORIZONTAL_Y_DOWN = $00000003;
  acamPostLocalXorYAxisY_HORIZONTAL_X_UP = $00000004;
  acamPostLocalXorYAxisX_HORIZONTAL4AXIS = $00000005;
  acamPostLocalXorYAxisY_HORIZONTAL4AXIS = $00000006;
  acamPostLocalXorYAxisX_TWIST_Y = $00000007;
  acamPostLocalXorYAxisY_TWIST_X = $00000008;

// Constants for enum AcamPostNumberFormat
type
  AcamPostNumberFormat = TOleEnum;
const
  acamPostNumberFormat1DECIMAL_WITH_0 = $00000001;
  acamPostNumberFormat2DECIMAL_NO_0 = $00000002;
  acamPostNumberFormat3DECIMAL_NO_0_OR_POINT = $00000003;
  acamPostNumberFormat4LEADING = $00000004;
  acamPostNumberFormat5TRAILING = $00000005;
  acamPostNumberFormat6INTEGER = $00000006;
  acamPostNumberFormat7INTEGER_LEAD_0 = $00000007;
  acamPostNumberFormat8INTEGER_LEAD_BLANK = $00000008;
  acamPostNumberFormat9INTEGER_LEFT_JUSTIFY = $00000009;
  acamPostNumberFormat10DECIMAL_LEAD_AND_TRAIL = $0000000A;
  acamPostNumberFormatTEXT = $00000065;
  acamPostNumberFormatTEXT_TRUNCATE = $00000066;
  acamPostNumberFormatTEXT_RIGHT_JUSTIFY = $00000067;
  acamPostNumberFormatTEXT_LEFT_JUSTIFY = $00000068;

// Constants for enum AcamPostDrillType
type
  AcamPostDrillType = TOleEnum;
const
  acamPostDrillTypeDRILL = $00000015;
  acamPostDrillTypePECK = $00000016;
  acamPostDrillTypeTAP = $00000017;
  acamPostDrillTypeBORE = $00000018;

// Constants for enum AcamPostLatheCycleType
type
  AcamPostLatheCycleType = TOleEnum;
const
  acamPostLatheCycleDIAMETER_ROUGH = $0000012C;
  acamPostLatheCycleDIAMETER_ROUGH_END = $0000012D;
  acamPostLatheCycleFACE_ROUGH = $00000131;
  acamPostLatheCycleFACE_ROUGH_END = $00000132;
  acamPostLatheCycleDRILL = $00000136;
  acamPostLatheCycleTAP = $00000137;
  acamPostLatheCycleDIAMETER_GROOVE = $00000140;
  acamPostLatheCycleDIAMETER_GROOVE_PROFILE = $00000145;
  acamPostLatheCycleDIAMETER_GROOVE_END = $00000146;
  acamPostLatheCycleFACE_GROOVE = $0000014A;
  acamPostLatheCycleFACE_GROOVE_PROFILE = $0000014F;
  acamPostLatheCycleFACE_GROOVE_END = $00000150;
  acamPostLatheCycleTHREAD = $00000154;

// Constants for enum AcamRoughMethod
type
  AcamRoughMethod = TOleEnum;
const
  acamRoughCONVENTIONAL = $00000000;
  acamRoughREVERSE = $00000001;

// Constants for enum AcamPostCAxisLines
type
  AcamPostCAxisLines = TOleEnum;
const
  acamPostCAxisLinesNONE = $00000000;
  acamPostCAxisLinesALL = $00000001;
  acamPostCAxisLinesUNFOLDED = $00000002;

// Constants for enum AcamSaveAsVersion
type
  AcamSaveAsVersion = TOleEnum;
const
  acamSaveAsCurrent = $00000000;
  acamSaveAsV6 = $00000001;
  acamSaveAsV7 = $00000002;
  acamSaveAsV8 = $00000003;
  acamSaveAsV9 = $00000004;
  acamSaveAsV10 = $00000005;
  acamSaveAsV11 = $00000006;
  acamSaveAsV12 = $00000007;
  acamSaveAsV13 = $00000008;
  acamSaveAsV14 = $00000009;
  acamSaveAsV15 = $0000000A;
  acamSaveAsV155 = $0000000B;
  acamSaveAsV16 = $0000000C;
  acamSaveAsV165 = $0000000D;
  acamSaveAsV17 = $0000000E;
  acamSaveAsV175 = $0000000F;
  acamSaveAsV18 = $00000010;
  acamSaveAsV20200 = $00000011;
  acamSaveAsV20201 = $00000012;
  acamSaveAsV20210 = $00000013;
  acamSaveAsV20220 = $00000014;
  acamSaveAsV2022 = $00000015;
  acamSaveAsV2023 = $00000016;
  acamSaveAsV2024 = $00000017;

// Constants for enum AcamSawCornerType
type
  AcamSawCornerType = TOleEnum;
const
  acamSawCUT_TO = $00000000;
  acamSawCUT_ON = $00000001;
  acamSawCUT_PAST = $00000002;

// Constants for enum AcamSawHeadPosition
type
  AcamSawHeadPosition = TOleEnum;
const
  acamSawHeadLEFT = $00000000;
  acamSawHeadRIGHT = $00000001;

// Constants for enum AcamLicenseError
type
  AcamLicenseError = TOleEnum;
const
  acamLicenseNoError = $00000000;
  acamNoModuleLicense = $00000004;
  acamNoNetworkModuleLicense = $0000000A;
  acamTooManyUsersModule = $0000000E;
  acamClockTamperDetected = $00000010;
  acamLicenseVersionTooOld = $00000011;

// Constants for enum AcamMCMoveType
type
  AcamMCMoveType = TOleEnum;
const
  acamMCMoveTOOL = $00000001;
  acamMCMovePART = $00000002;

// Constants for enum AcamMCRotateType
type
  AcamMCRotateType = TOleEnum;
const
  acamMCRotateNONE = $00000000;
  acamMCRotateTOOL = $00000001;
  acamMCRotatePART = $00000002;

// Constants for enum AcamMachineComponentType
type
  AcamMachineComponentType = TOleEnum;
const
  acamMachineComponentTypeNONE = $00000000;
  acamMachineComponentTypeFIXED = $00000001;
  acamMachineComponentTypeMOVE_WITH_TOOL = $00000002;
  acamMachineComponentTypeMOVE_WITH_PART = $00000003;

// Constants for enum AcamStepTranslator
type
  AcamStepTranslator = TOleEnum;
const
  acamStepASK = $FFFFFFFF;
  acamStepSURFACES = $00000000;
  acamStepSOLID = $00000001;

// Constants for enum AcamPostRapidApproach
type
  AcamPostRapidApproach = TOleEnum;
const
  acamPostRapidApproachMANUAL = $00000000;
  acamPostRapidApproachZX = $00000001;
  acamPostRapidApproachXZ = $00000002;
  acamPostRapidApproachDIRECT = $00000003;

// Constants for enum AcamPostRapidRetract
type
  AcamPostRapidRetract = TOleEnum;
const
  acamPostRapidRetractMANUAL = $00000000;
  acamPostRapidRetractXZ = $00000001;
  acamPostRapidRetractZX = $00000002;
  acamPostRapidRetractDIRECT = $00000003;

// Constants for enum AcamProjectBarPage
type
  AcamProjectBarPage = TOleEnum;
const
  acamProjectBarPageLAYERS = $00000000;
  acamProjectBarPageWORKPLANES = $00000001;
  acamProjectBarPageOPERATIONS = $00000002;
  acamProjectBarPageSTYLES = $00000003;
  acamProjectBarPageSIMULATION = $00000004;

// Constants for enum AcamSimulationType
type
  AcamSimulationType = TOleEnum;
const
  acamSimulationTypeNONE = $00000000;
  acamSimulationTypeSHADE = $00000001;
  acamSimulationTypeSOLID = $00000002;
  acamSimulationTypeLATHERZ = $00000003;
  acamSimulationTypeMILL_SINGLE_STEP_WP = $00000004;

// Constants for enum AcamSolidSimulationStatus
type
  AcamSolidSimulationStatus = TOleEnum;
const
  acamSimulationStatusNONE = $00000000;
  acamSimulationStatusSIMULATING = $00000001;
  acamSimulationStatusDISPLAY = $00000002;

// Constants for enum AcamMEApproachType
type
  AcamMEApproachType = TOleEnum;
const
  acamMEApproachAutomatic = $00000000;
  acamMEApproachPreDrilledHoles = $00000001;
  acamMEApproachHelix = $00000002;
  acamMEApproachRamp = $00000003;

// Constants for enum AcamMillType
type
  AcamMillType = TOleEnum;
const
  AcamMillTypeClimb = $00000000;
  AcamMillTypeConventional = $00000001;
  AcamMillTypeOptimised = $00000002;

// Constants for enum AcamMELinkMethod
type
  AcamMELinkMethod = TOleEnum;
const
  AcamMELinkMethodAlwaysRamp = $00000001;
  AcamMELinkMethodStayAtDepth = $00000002;
  AcamMELinkMethodOptimised = $00000003;

// Constants for enum AcamMELinkType
type
  AcamMELinkType = TOleEnum;
const
  AcamMELinkTypeOptimised = $00000000;
  AcamMELinkTypeClearance = $00000001;

// Constants for enum AcamMECornerType
type
  AcamMECornerType = TOleEnum;
const
  AcamMECornerTypeConical = $00000000;
  AcamMECornerTypeConstant = $00000001;
  AcamMECornerTypeSharp = $00000002;

// Constants for enum AcamSolidSimulationResult
type
  AcamSolidSimulationResult = TOleEnum;
const
  acamSimulationResultOK = $00000000;
  acamSimulationResultNoMaterial = $00000001;
  acamSimulationResultNoDefaultMaterial = $00000002;
  acamSimulationResultDLLError = $00000003;
  acamSimulationResultInitError = $00000004;
  acamSimulationResultClash = $00000005;
  acamSimulationResultInvalidTool = $00000006;
  acamSimulationResultGeneralError = $00000007;
  acamSimulationResultInvalidTurretGroup = $00000008;

// Constants for enum AcamAnimateWPMoves
type
  AcamAnimateWPMoves = TOleEnum;
const
  acamAnimateWPMovesAuto = $00000000;
  acamAnimateWPMovesAlways = $00000001;
  acamAnimateWPMovesNever = $00000002;

// Constants for enum AcamStockType
type
  AcamStockType = TOleEnum;
const
  acamStockNone = $00000000;
  acamStockMain = $00000001;
  acamStockAdditional = $00000002;

// Constants for enum AcamSpindleType
type
  AcamSpindleType = TOleEnum;
const
  acamSpindleMain = $00000000;
  acamSpindleSub = $00000001;
  acamSpindleNone = $00000002;

// Constants for enum acamGrooveROUGH
type
  acamGrooveROUGH = TOleEnum;
const
  acamGrooveROUGHNone = $00000000;
  acamGrooveROUGHSingle = $00000001;
  acamGrooveROUGHMulti = $00000002;

// Constants for enum AcamGrooveStart
type
  AcamGrooveStart = TOleEnum;
const
  acamGrooveSTARTStart = $00000000;
  acamGrooveSTARTAuto = $00000001;
  acamGrooveSTARTEnd = $00000002;
  acamGrooveSTARTManual = $00000003;

// Constants for enum AcamOrderWPRotateAbout
type
  AcamOrderWPRotateAbout = TOleEnum;
const
  acamOrderWPRotateX = $00000000;
  acamOrderWPRotateY = $00000001;
  acamOrderWPRotateXZ = $00000002;
  acamOrderWPRotateYZ = $00000003;

// Constants for enum AcamOrderWP5AxisControl
type
  AcamOrderWP5AxisControl = TOleEnum;
const
  acamOrderWPXYGTZ = $00000000;
  acamOrderWPZGTXY = $00000001;
  acamOrderWPClosestVector = $00000002;

// Constants for enum AcamPreviewImageType
type
  AcamPreviewImageType = TOleEnum;
const
  acamImageJPEG = $00000000;
  acamImagePNG = $00000001;

// Constants for enum AcamGrooveWidthOfCutMethod
type
  AcamGrooveWidthOfCutMethod = TOleEnum;
const
  acamGrooveWOCConstant = $00000000;
  acamGrooveWOCVariable = $00000001;
  acamGrooveWOCConstantAndLastCut = $00000002;

// Constants for enum AcamLinkMethod
type
  AcamLinkMethod = TOleEnum;
const
  acamLinkSTRAIGHT = $00000000;
  acamLinkNONE = $00000001;
  acamLinkSLINK = $00000002;
  acamLinkLOOPED = $00000003;

// Constants for enum AcamSaveFilter
type
  AcamSaveFilter = TOleEnum;
const
  acamSaveAll = $00000000;
  acamSaveSelected = $00000001;
  acamSaveUnselected = $00000002;
  acamSaveVisible = $00000003;
  acamSaveInvisible = $00000004;

// Constants for enum AcamAssociateType
type
  AcamAssociateType = TOleEnum;
const
  acamAssociateMachine = $00000001;
  acamAssociateFoulCheck = $00000002;
  acamAssociateMaterial = $00000003;

// Constants for enum AcamLeadSide
type
  AcamLeadSide = TOleEnum;
const
  acamLeadLEFT = $00000000;
  acamLeadCENTER = $00000001;
  acamLeadRIGHT = $00000002;

// Constants for enum AcamOnUpdateReturn
type
  AcamOnUpdateReturn = TOleEnum;
const
  acamOnUpdate_NotDefined = $00000000;
  acamOnUpdate_UncheckedDisabled = $0000000A;
  acamOnUpdate_UncheckedEnabled = $0000000B;
  acamOnUpdate_CheckedDisabled = $0000000C;
  acamOnUpdate_CheckedEnabled = $0000000D;

// Constants for enum AcamWheelCutOrder
type
  AcamWheelCutOrder = TOleEnum;
const
  acamWheelCutOrderDepth = $00000000;
  acamWheelCutOrderLevel = $00000001;

// Constants for enum AcamWheelLeadType
type
  AcamWheelLeadType = TOleEnum;
const
  acamWheelLeadHorizontal = $00000000;
  acamWheelLeadVertical = $00000001;
  acamWheelLeadTangential = $00000002;

// Constants for enum AcamWheelMethod
type
  AcamWheelMethod = TOleEnum;
const
  acamWheelMethodHorizontal = $00000000;
  acamWheelMethodVertical = $00000001;
  acamWheelMethodNormal = $00000002;

// Constants for enum AcamMachiningEngineStrategy
type
  AcamMachiningEngineStrategy = TOleEnum;
const
  acamMESParallelLace = $00000001;
  acamMESHorizontalZ = $00000002;
  acamMESRestFinish = $00000003;
  acamMESConstantCusp = $00000005;
  acamMESFlatland = $00000006;
  acamMESPencil = $00000008;
  acamMESRestFinishSteepShallow = $0000000F;

// Constants for enum AcamStepDirection
type
  AcamStepDirection = TOleEnum;
const
  acamStepRIGHT = $00000000;
  acamStepLEFT = $00000001;

// Constants for enum AcamPerpendicularLace
type
  AcamPerpendicularLace = TOleEnum;
const
  acamPerpLaceNone = $00000000;
  acamPerpLaceBounded = $00000001;
  acamPerpLaceUnbounded = $00000002;

// Constants for enum AcamUpDownStrategy
type
  AcamUpDownStrategy = TOleEnum;
const
  acamUpDownNone = $00000000;
  acamUpDownDown = $00000001;
  acamUpDownUp = $00000002;

// Constants for enum AcamFinishCorners
type
  AcamFinishCorners = TOleEnum;
const
  acamFinishCornersRound = $00000000;
  acamFinishCornersSharp = $00000001;
  acamFinishCornersHighSpeed = $00000002;
  acamFinishCornersLoop = $00000003;

// Constants for enum AcamFinishShallowAreas
type
  AcamFinishShallowAreas = TOleEnum;
const
  acamFSANone = $00000000;
  acamFSAConstantCusp = $00000001;
  acamFSAProjected = $00000002;
  acamFSALace = $00000003;

// Constants for enum AcamFlatlandStrategy
type
  AcamFlatlandStrategy = TOleEnum;
const
  acamFLSConcentric = $00000001;
  acamFLSLace = $00000002;
  acamFLSFinish = $00000003;

// Constants for enum AcamTurretType
type
  AcamTurretType = TOleEnum;
const
  acamTTRotating = $00000000;
  acamTTLinear = $00000001;
  acamTTToolChanger = $00000002;

// Constants for enum AcamTurretAxis
type
  AcamTurretAxis = TOleEnum;
const
  acamTAxisNone = $00000000;
  acamTAxisX = $00000001;
  acamTAxisY = $00000002;
  acamTAxisZ = $00000003;

// Constants for enum AcamWheelCutSurfaceOrder
type
  AcamWheelCutSurfaceOrder = TOleEnum;
const
  acamWheelCutSurfaceOrderDepth = $00000000;
  acamWheelCutSurfaceOrderLevel = $00000001;
  acamWheelCutSurfaceOrderDepthAndArea = $00000002;

// Constants for enum AcamWheelCutDirection
type
  AcamWheelCutDirection = TOleEnum;
const
  acamWheelCutDirectionPlusToMinus = $00000000;
  acamWheelCutDirectionMinusToPlus = $00000001;

// Constants for enum AcamWheelCutSurfaceMethod
type
  AcamWheelCutSurfaceMethod = TOleEnum;
const
  acamWheelSurfaceMethodRoughing = $00000000;
  acamWheelSurfaceMethodFinishing = $00000001;
  acamWheelSurfaceMethodGuideCurveFinishing = $00000002;
  acamWheelSurfaceMethodSideCutFinishing = $00000003;

// Constants for enum AcamUserAbortType
type
  AcamUserAbortType = TOleEnum;
const
  acamUserAbortQuitCommand = $00000000;
  acamUserAbortAutoClose = $00000001;

// Constants for enum AcamInitAddInAction
type
  AcamInitAddInAction = TOleEnum;
const
  acamInitAddInActionInitialise = $00000001;
  acamInitAddInActionReload = $00000002;

// Constants for enum AcamDrillAutoZBlindHoles
type
  AcamDrillAutoZBlindHoles = TOleEnum;
const
  acamDrillBlindAuto = $00000000;
  acamDrillBlindShoulder = $00000001;
  acamDrillBlindDrillTip = $00000002;

// Constants for enum AcamDrillAutoZThroughHoles
type
  AcamDrillAutoZThroughHoles = TOleEnum;
const
  acamDrillThroughShoulder = $00000000;
  acamDrillThroughDrillTip = $00000001;

// Constants for enum AcamPathsInsideOrIntersecting
type
  AcamPathsInsideOrIntersecting = TOleEnum;
const
  acamPerformSheetCheck = $00000001;
  acamIncludeItemNumber = $00000002;
  acamIncludeSheetBubble = $00000004;
  acamIncludeVisibleOnly = $00000008;

// Constants for enum AcamMCAxis
type
  AcamMCAxis = TOleEnum;
const
  acamMCAxisNone = $FFFFFFFF;
  acamMCAxisX = $00000000;
  acamMCAxisY = $00000001;
  acamMCAxisZ = $00000002;
  acamMCAxisA = $00000003;
  acamMCAxisB = $00000004;
  acamMCAxisC = $00000005;

// Constants for enum AcamSolidPartFilenameModifier
type
  AcamSolidPartFilenameModifier = TOleEnum;
const
  acamSolidPartName = $00000000;
  acamAppendSolidPartIndex = $00000001;
  acamPrependSolidPartIndex = $00000002;
  acamAppendSolidPartCounter = $00000003;
  acamPrependSolidPartCounter = $00000004;

// Constants for enum AcamDialogIconsSize
type
  AcamDialogIconsSize = TOleEnum;
const
  acamDialogIconsSmall = $00000000;
  acamDialogIconsLarge = $00000001;

// Constants for enum AcamSaveToolAsSTLFlags
type
  AcamSaveToolAsSTLFlags = TOleEnum;
const
  acamOutputAsMetric = $00000001;

// Constants for enum AcamWheelManageGuardAngle
type
  AcamWheelManageGuardAngle = TOleEnum;
const
  acamManageGuardAngleNone = $00000000;
  acamManageGuardAngleConvexHull = $00000001;
  acamManageGuardAngleZAxis = $00000002;

// Constants for enum AcamMessageBarIcon
type
  AcamMessageBarIcon = TOleEnum;
const
  acamMessageBarIconNone = $00000000;
  acamMessageBarIconError = $00000001;
  acamMessageBarIconInformation = $00000002;
  acamMessageBarIconQuestion = $00000003;
  acamMessageBarIconShield = $00000004;
  acamMessageBarIconWarning = $00000005;

// Constants for enum AcamSkewCorner
type
  AcamSkewCorner = TOleEnum;
const
  acamSkewCornerTopRight = $00000001;
  acamSkewCornerTopLeft = $00000002;
  acamSkewCornerBottomRight = $00000003;
  acamSkewCornerBottomLeft = $00000004;

// Constants for enum AcamStartPoint
type
  AcamStartPoint = TOleEnum;
const
  acamStartPointStartOfLongestEdge = $00000000;
  acamStartPointMiddleOfLongestEdge = $00000001;
  acamStartPointEndOfLongestEdge = $00000002;
  acamStartPointStartOfShortestEdge = $00000003;
  acamStartPointMiddleOfShortestEdge = $00000004;
  acamStartPointEndOfShortestEdge = $00000005;
  acamStartPointBottomLeft = $00000006;
  acamStartPointTopLeft = $00000007;
  acamStartPointBottomRight = $00000008;
  acamStartPointTopRight = $00000009;
  acamStartPointNoChange = $0000000A;

// Constants for enum AcamCutDirection
type
  AcamCutDirection = TOleEnum;
const
  acamCutDirectionBiDirectional = $00000000;
  acamCutDirectionConventional = $00000001;
  acamCutDirectionClimb = $00000002;

// Constants for enum AcamDXFDWGTranslator
type
  AcamDXFDWGTranslator = TOleEnum;
const
  acamDXFDWGTranslatorAskUser = $FFFFFFFF;
  acamDXFDWGTranslatorStandard = $00000000;
  acamDXFDWGTranslatorSolidLink = $00000001;
  acamDXFDWGTranslatorBoth = $00000002;

// Constants for enum AcamMCCompStartPoint
type
  AcamMCCompStartPoint = TOleEnum;
const
  acamMCCompStartPointInvalid = $00000000;
  acamMCCompStartPointValid = $00000001;
  acamMCCompStartPointNotGood = $00000002;

// Constants for enum AcamPostSimCoords
type
  AcamPostSimCoords = TOleEnum;
const
  acamPostSimCoordsGlobal = $00000000;
  acamPostSimCoordsFixed = $00000001;
  acamPostSimCoordsFixedIncr = $00000002;

// Constants for enum AcamPostSimAxis
type
  AcamPostSimAxis = TOleEnum;
const
  acamPostSimAxisX = $00000001;
  acamPostSimAxisY = $00000002;
  acamPostSimAxisZ = $00000004;
  acamPostSimAxisXY = $00000003;
  acamPostSimAxisYZ = $00000006;
  acamPostSimAxisXZ = $00000005;
  acamPostSimAxisXYZ = $00000007;

// Constants for enum AcamPolishStyle
type
  AcamPolishStyle = TOleEnum;
const
  acamPolishStyleElliptical = $00000000;
  acamPolishStyleCircular = $00000001;

// Constants for enum AcamLatheWaveformExtendToStock
type
  AcamLatheWaveformExtendToStock = TOleEnum;
const
  acamLatheWaveformExtendToStockOff = $00000000;
  acamLatheWaveformExtendToStockAlongToolAxis = $00000001;
  acamLatheWaveformExtendToStockAlongProfile = $00000002;
  acamLatheWaveformExtendToStockRight = $00000003;
  acamLatheWaveformExtendToStockUp = $00000004;
  acamLatheWaveformExtendToStockLeft = $00000005;
  acamLatheWaveformExtendToStockDown = $00000006;

// Constants for enum AcamNCVerification
type
  AcamNCVerification = TOleEnum;
const
  acamNCVerificationNone = $00000000;
  acamNCVerificationStandard = $00000001;
  acamNCVerificationAdvanced = $00000002;

// Constants for enum AcamPostNestSheetDatum
type
  AcamPostNestSheetDatum = TOleEnum;
const
  acamPostNestSheetDatumBOTTOM_LEFT = $00000000;
  acamPostNestSheetDatumTOP_LEFT = $00000001;
  acamPostNestSheetDatumTOP_RIGHT = $00000002;
  acamPostNestSheetDatumBOTTOM_RIGHT = $00000003;

// Constants for enum AcamPostOutputSawLocation
type
  AcamPostOutputSawLocation = TOleEnum;
const
  acamPostOutputSawCenterBottom = $00000000;
  acamPostOutputSawEdgeBottom = $00000001;
  acamPostOutputSawEdgeMiddle = $00000002;
  acamPostOutputSawEdgeTop = $00000003;

// Constants for enum AcamSawInternalArcTilt
type
  AcamSawInternalArcTilt = TOleEnum;
const
  acamSawInternalArcTiltAutomatic = $00000000;
  acamSawInternalArcTiltSpecified = $00000001;

// Constants for enum AcamSawScratchCutFirstDirection
type
  AcamSawScratchCutFirstDirection = TOleEnum;
const
  acamSawScratchCutFirstDirectionSame = $00000000;
  acamSawScratchCutFirstDirectionOpposite = $00000001;

// Constants for enum AcamSawFoulAvoidance
type
  AcamSawFoulAvoidance = TOleEnum;
const
  acamSawFoulAvoidanceOperationGeometry = $00000000;
  acamSawFoulAvoidanceNone = $00000001;
  acamSawFoulAvoidanceSelectedGeometry = $00000002;

// Constants for enum AcamSawPlungeType
type
  AcamSawPlungeType = TOleEnum;
const
  acamSawPlungeTypeNone = $00000000;
  acamSawPlungeTypeAutomatic = $00000001;
  acamSawPlungeTypeAtStart = $00000002;
  acamSawPlungeTypeAtEnd = $00000003;
  acamSawPlungeTypeAtStartAndEnd = $00000004;

type

// *********************************************************************//
// Forward declaration of types defined in TypeLibrary                    
// *********************************************************************//
  IV75Acam = interface;
  IV75AcamDisp = dispinterface;
  IAlphaCamApp = interface;
  IAlphaCamAppDisp = dispinterface;
  IDrawing = interface;
  IDrawingDisp = dispinterface;
  IPath = interface;
  IPathDisp = dispinterface;
  ILayer = interface;
  ILayerDisp = dispinterface;
  IPaths = interface;
  IPathsDisp = dispinterface;
  IDragEvents = interface;
  IDragEventsDisp = dispinterface;
  ISplines = interface;
  ISplinesDisp = dispinterface;
  ISpline = interface;
  ISplineDisp = dispinterface;
  IWorkPlane = interface;
  IWorkPlaneDisp = dispinterface;
  ITexts = interface;
  ITextsDisp = dispinterface;
  IText = interface;
  ITextDisp = dispinterface;
  ITextLines = interface;
  ITextLinesDisp = dispinterface;
  ITextLine = interface;
  ITextLineDisp = dispinterface;
  ISolidParts = interface;
  ISolidPartsDisp = dispinterface;
  ISolidPart = interface;
  ISolidPartDisp = dispinterface;
  ISurfaces = interface;
  ISurfacesDisp = dispinterface;
  ISurface = interface;
  ISurfaceDisp = dispinterface;
  ITrimBoundarys = interface;
  ITrimBoundarysDisp = dispinterface;
  ITrimBoundary = interface;
  ITrimBoundaryDisp = dispinterface;
  IElement = interface;
  IElementDisp = dispinterface;
  ICircleProperties = interface;
  ICirclePropertiesDisp = dispinterface;
  IMillTool = interface;
  IMillToolDisp = dispinterface;
  ITurnProgrammingPoints = interface;
  ITurnProgrammingPointsDisp = dispinterface;
  ITurnProgrammingPoint = interface;
  ITurnProgrammingPointDisp = dispinterface;
  IAPTTool = interface;
  IAPTToolDisp = dispinterface;
  IToolTurret = interface;
  IToolTurretDisp = dispinterface;
  IToolInTurrets = interface;
  IToolInTurretsDisp = dispinterface;
  IToolInTurret = interface;
  IToolInTurretDisp = dispinterface;
  IMultiDrillUnit = interface;
  IMultiDrillUnitDisp = dispinterface;
  IMDUToolStations = interface;
  IMDUToolStationsDisp = dispinterface;
  IMDUToolStation = interface;
  IMDUToolStationDisp = dispinterface;
  IMDUToolLocationPoints = interface;
  IMDUToolLocationPointsDisp = dispinterface;
  IMDUToolLocationPoint = interface;
  IMDUToolLocationPointDisp = dispinterface;
  IMillData = interface;
  IMillDataDisp = dispinterface;
  IMillManualToolPath = interface;
  IMillManualToolPathDisp = dispinterface;
  IMillDataMachiningEngine = interface;
  IMillDataMachiningEngineDisp = dispinterface;
  IAlphacamObjects = interface;
  IAlphacamObjectsDisp = dispinterface;
  ILeadData = interface;
  ILeadDataDisp = dispinterface;
  ILeadData3D = interface;
  ILeadData3DDisp = dispinterface;
  IWheelCutData = interface;
  IWheelCutDataDisp = dispinterface;
  ICut2GeosData = interface;
  ICut2GeosDataDisp = dispinterface;
  IWheelCutSurfaceData = interface;
  IWheelCutSurfaceDataDisp = dispinterface;
  ITagData = interface;
  ITagDataDisp = dispinterface;
  IRectangleProperties = interface;
  IRectanglePropertiesDisp = dispinterface;
  IElements = interface;
  IElementsDisp = dispinterface;
  ILaserData = interface;
  ILaserDataDisp = dispinterface;
  ILaserManualToolPath = interface;
  ILaserManualToolPathDisp = dispinterface;
  IWireData = interface;
  IWireDataDisp = dispinterface;
  ITurnData = interface;
  ITurnDataDisp = dispinterface;
  ITurnThreadData = interface;
  ITurnThreadDataDisp = dispinterface;
  ITurnManualToolPath = interface;
  ITurnManualToolPathDisp = dispinterface;
  ITurnGrooveData = interface;
  ITurnGrooveDataDisp = dispinterface;
  ITurnGrooveFinishData = interface;
  ITurnGrooveFinishDataDisp = dispinterface;
  IGeoBitmap = interface;
  IGeoBitmapDisp = dispinterface;
  IPolyLine = interface;
  IPolyLineDisp = dispinterface;
  IGeo2D = interface;
  IGeo2DDisp = dispinterface;
  IGeoCad = interface;
  IGeoCadDisp = dispinterface;
  IMaterial = interface;
  IMaterialDisp = dispinterface;
  IMaterials = interface;
  IMaterialsDisp = dispinterface;
  IWorkPlanes = interface;
  IWorkPlanesDisp = dispinterface;
  ILayers = interface;
  ILayersDisp = dispinterface;
  IOperations = interface;
  IOperationsDisp = dispinterface;
  IOperation = interface;
  IOperationDisp = dispinterface;
  ISubOperations = interface;
  ISubOperationsDisp = dispinterface;
  ISubOperation = interface;
  ISubOperationDisp = dispinterface;
  IDrawingOptions = interface;
  IDrawingOptionsDisp = dispinterface;
  IFastGeometry = interface;
  IFastGeometryDisp = dispinterface;
  IDimension = interface;
  IDimensionDisp = dispinterface;
  IViewWindows = interface;
  IViewWindowsDisp = dispinterface;
  IViewWindow = interface;
  IViewWindowDisp = dispinterface;
  IClamps = interface;
  IClampsDisp = dispinterface;
  IClamp = interface;
  IClampDisp = dispinterface;
  IWorkpieces = interface;
  IWorkpiecesDisp = dispinterface;
  IWorkpiece = interface;
  IWorkpieceDisp = dispinterface;
  IMachineConfiguration = interface;
  IMachineConfigurationDisp = dispinterface;
  IMachineComponents = interface;
  IMachineComponentsDisp = dispinterface;
  IMachineComponent = interface;
  IMachineComponentDisp = dispinterface;
  ISnapData = interface;
  ISnapDataDisp = dispinterface;
  ILatheMachineConfiguration = interface;
  ILatheMachineConfigurationDisp = dispinterface;
  IR2V = interface;
  IR2VDisp = dispinterface;
  IShadedBall = interface;
  IShadedBallDisp = dispinterface;
  IToolTurrets = interface;
  IToolTurretsDisp = dispinterface;
  IPathsBuilder = interface;
  IPathsBuilderDisp = dispinterface;
  ICadInputSettings = interface;
  ICadInputSettingsDisp = dispinterface;
  IFrame = interface;
  IFrameDisp = dispinterface;
  ICommandItem = interface;
  ICommandItemDisp = dispinterface;
  IAddInInterface = interface;
  IAddInInterfaceDisp = dispinterface;
  IAddInNotifications = interface;
  IAddInNotificationsDisp = dispinterface;
  IAddInPostInterface = interface;
  IAddInPostInterfaceDisp = dispinterface;
  IMachiningDefaults = interface;
  IMachiningDefaultsDisp = dispinterface;
  IThreadDefinition = interface;
  IThreadDefinitionDisp = dispinterface;
  IMillStyles = interface;
  IMillStylesDisp = dispinterface;
  IMillStyle = interface;
  IMillStyleDisp = dispinterface;
  IMillSubStyles = interface;
  IMillSubStylesDisp = dispinterface;
  IMillSubStyle = interface;
  IMillSubStyleDisp = dispinterface;
  IPostConfigure = interface;
  IPostConfigureDisp = dispinterface;
  IPostFormat = interface;
  IPostFormatDisp = dispinterface;
  IPostUserVariable = interface;
  IPostUserVariableDisp = dispinterface;
  IVersionInformation = interface;
  IVersionInformationDisp = dispinterface;
  ILicense = interface;
  ILicenseDisp = dispinterface;
  IUncopyableAttribute = interface;
  IUncopyableAttributeDisp = dispinterface;
  IDrawings = interface;
  IDrawingsDisp = dispinterface;
  IParametricSketch = interface;
  IParametricSketchDisp = dispinterface;
  IApplicationOptions = interface;
  IApplicationOptionsDisp = dispinterface;
  IDragDummy = interface;
  IDragDummyDisp = dispinterface;
  IPathEx = interface;
  IFrameEx = interface;
  IPostData = interface;
  IPostDataDisp = dispinterface;
  IPostVariables = interface;
  IPostVariablesDisp = dispinterface;
  IPostArrayVariables = interface;
  IPostArrayVariablesDisp = dispinterface;
  IPostSimulation = interface;
  IPostSimulationDisp = dispinterface;
  ISolidPartEx = interface;
  IPartFacets = interface;
  ISolidPartFaceList = interface;
  ICommandItemEvents = interface;
  ICommandItemEventsDisp = dispinterface;
  IAddInInterfaceEvents = interface;
  IAddInInterfaceEventsDisp = dispinterface;
  IEventData = interface;
  IEventDataDisp = dispinterface;
  IEventDataFileName = interface;
  IEventDataFileNameDisp = dispinterface;
  IEventDataUIVersion = interface;
  IEventDataUIVersionDisp = dispinterface;
  IEventDataText = interface;
  IEventDataTextDisp = dispinterface;
  IAddInNotificationsEvents = interface;
  IAddInNotificationsEventsDisp = dispinterface;
  IAddInPostInterfaceEvents = interface;
  IAddInPostInterfaceEventsDisp = dispinterface;

// *********************************************************************//
// Declaration of CoClasses defined in Type Library                       
// (NOTE: Here we map each CoClass to its Default Interface)              
// *********************************************************************//
  Drawing = IDrawing;
  Element = IElement;
  Elements = IElements;
  DragEvents = IDragDummy;
  Path = IPath;
  Paths = IPaths;
  Layer = ILayer;
  Layers = ILayers;
  WorkPlane = IWorkPlane;
  WorkPlanes = IWorkPlanes;
  CircleProperties = ICircleProperties;
  Geo2D = IGeo2D;
  GeoCad = IGeoCad;
  PolyLine = IPolyLine;
  Material = IMaterial;
  Materials = IMaterials;
  CadInputSettings = ICadInputSettings;
  Spline = ISpline;
  Surface = ISurface;
  Dimension = IDimension;
  Frame = IFrame;
  RectangleProperties = IRectangleProperties;
  MillTool = IMillTool;
  MillData = IMillData;
  WireData = IWireData;
  TurnData = ITurnData;
  LaserData = ILaserData;
  MillManualToolPath = IMillManualToolPath;
  Operation = IOperation;
  Operations = IOperations;
  SubOperation = ISubOperation;
  SubOperations = ISubOperations;
  DrawingOptions = IDrawingOptions;
  FastGeometry = IFastGeometry;
  Splines = ISplines;
  Surfaces = ISurfaces;
  TrimBoundary = ITrimBoundary;
  TrimBoundarys = ITrimBoundarys;
  Text = IText;
  Texts = ITexts;
  TextLine = ITextLine;
  TextLines = ITextLines;
  TurnProgrammingPoint = ITurnProgrammingPoint;
  TurnProgrammingPoints = ITurnProgrammingPoints;
  MachiningDefaults = IMachiningDefaults;
  TurnThreadData = ITurnThreadData;
  ThreadDefinition = IThreadDefinition;
  TurnManualToolPath = ITurnManualToolPath;
  MillSubStyle = IMillSubStyle;
  MillSubStyles = IMillSubStyles;
  MillStyle = IMillStyle;
  MillStyles = IMillStyles;
  LeadData = ILeadData;
  ViewWindow = IViewWindow;
  ViewWindows = IViewWindows;
  PostData = IPostData;
  PostVariables = IPostVariables;
  PostConfigure = IPostConfigure;
  PostFormat = IPostFormat;
  PostUserVariable = IPostUserVariable;
  PostArrayVariables = IPostArrayVariables;
  PostSimulation = IPostSimulation;
  LaserManualToolPath = ILaserManualToolPath;
  Clamp = IClamp;
  Clamps = IClamps;
  SolidPart = ISolidPart;
  SolidParts = ISolidParts;
  Workpiece = IWorkpiece;
  Workpieces = IWorkpieces;
  VersionInformation = IVersionInformation;
  License = ILicense;
  MachineConfiguration = IMachineConfiguration;
  MachineComponent = IMachineComponent;
  MachineComponents = IMachineComponents;
  SnapData = ISnapData;
  V75AcamRouter = IV75Acam;
  V75AcamMill = IV75Acam;
  V75AcamTurning = IV75Acam;
  V75AcamMarble = IV75Acam;
  V75AcamLaser = IV75Acam;
  V75AcamWire = IV75Acam;
  V75AcamProutaps = IV75Acam;
  V75AcamCADExpress = IV75Acam;
  GeoBitmap = IGeoBitmap;
  LatheMachineConfiguration = ILatheMachineConfiguration;
  MillDataMachiningEngine = IMillDataMachiningEngine;
  R2V = IR2V;
  TurnGrooveData = ITurnGrooveData;
  TurnGrooveFinishData = ITurnGrooveFinishData;
  UncopyableAttribute = IUncopyableAttribute;
  AlphacamObjects = IAlphacamObjects;
  LeadData3D = ILeadData3D;
  CommandItem = ICommandItem;
  Drawings = IDrawings;
  APTTool = IAPTTool;
  ShadedBall = IShadedBall;
  WheelCutData = IWheelCutData;
  Cut2GeosData = ICut2GeosData;
  ToolInTurret = IToolInTurret;
  ToolInTurrets = IToolInTurrets;
  ToolTurret = IToolTurret;
  ToolTurrets = IToolTurrets;
  WheelCutSurfaceData = IWheelCutSurfaceData;
  MultiDrillUnit = IMultiDrillUnit;
  MDUToolStation = IMDUToolStation;
  MDUToolStations = IMDUToolStations;
  MDUToolLocationPoint = IMDUToolLocationPoint;
  MDUToolLocationPoints = IMDUToolLocationPoints;
  TagData = ITagData;
  ParametricSketch = IParametricSketch;
  AddInInterface = IAddInInterface;
  AddInNotifications = IAddInNotifications;
  EventData = IEventData;
  EventDataFileName = IEventDataFileName;
  EventDataUIVersion = IEventDataUIVersion;
  EventDataText = IEventDataText;
  PathsBuilder = IPathsBuilder;
  ApplicationOptions = IApplicationOptions;
  AddInPostInterface = IAddInPostInterface;
  App = IAlphaCamApp;


// *********************************************************************//
// Declaration of structures, unions and aliases.                         
// *********************************************************************//
  PDouble1 = ^Double; {*}
  PInteger1 = ^Integer; {*}


// *********************************************************************//
// Interface: IV75Acam
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {46E2D790-60B3-4968-AF05-EA319DDF90E1}
// *********************************************************************//
  IV75Acam = interface(IDispatch)
    ['{46E2D790-60B3-4968-AF05-EA319DDF90E1}']
    function Get_App: IAlphaCamApp; safecall;
    property App: IAlphaCamApp read Get_App;
  end;

// *********************************************************************//
// DispIntf:  IV75AcamDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {46E2D790-60B3-4968-AF05-EA319DDF90E1}
// *********************************************************************//
  IV75AcamDisp = dispinterface
    ['{46E2D790-60B3-4968-AF05-EA319DDF90E1}']
    property App: IAlphaCamApp readonly dispid 1;
  end;

// *********************************************************************//
// Interface: IAlphaCamApp
// Flags:     (4560) Hidden Dual NonExtensible OleAutomation Dispatchable
// GUID:      {88A2FF74-4309-11D2-9861-00104B4AF281}
// *********************************************************************//
  IAlphaCamApp = interface(IDispatch)
    ['{88A2FF74-4309-11D2-9861-00104B4AF281}']
    function Get_Visible: WordBool; safecall;
    procedure Set_Visible(pVal: WordBool); safecall;
    function Get_ActiveDrawing: IDrawing; safecall;
    function Get_Application: IAlphaCamApp; safecall;
    function Get_LicomdatPath: WideString; safecall;
    function Get_LicomdirPath: WideString; safecall;
    function Get_CadInputSettings: ICadInputSettings; safecall;
    function Get_Frame: IFrame; safecall;
    procedure New; safecall;
    function OpenDrawing(const Name: WideString): IDrawing; safecall;
    procedure OpenIgesFile(const Name: WideString; Clear: WordBool; TransType: AcamIgesTranslator); safecall;
    procedure OpenDxfFile(const Name: WideString; Clear: WordBool); safecall;
    procedure OpenCadlFile(const Name: WideString; Clear: WordBool); safecall;
    procedure OpenVdaFile(const Name: WideString; Clear: WordBool); safecall;
    procedure OpenAnvilFile(const Name: WideString; Clear: WordBool); safecall;
    procedure OpenStlFile(const Name: WideString; Clear: WordBool); safecall;
    procedure SelectPost(const Name: WideString); safecall;
    procedure InputNcFile(const Name: WideString; Clear: WordBool; AsToolpaths: WordBool; 
                          LineByLine: WordBool; UseM06: WordBool); safecall;
    function CreateMillData: IMillData; safecall;
    function CreateTool: IMillTool; safecall;
    function SelectTool(const Name: WideString): IMillTool; safecall;
    function OpenTool(const Name: WideString): IMillTool; safecall;
    procedure SetPostUserVariable(const Name: WideString; const Value: WideString); safecall;
    function ShellAndWait(const Name: WideString): WordBool; safecall;
    function CreateWireData: IWireData; safecall;
    function OpenTempDrawing(const Name: WideString): IDrawing; safecall;
    function OpenTempDxfFile(const Name: WideString): IDrawing; safecall;
    function Get_ProgramLetter: Smallint; safecall;
    function Get_PostFileName: WideString; safecall;
    function GetCurrentTool: IMillTool; safecall;
    function GetAlphaCamFileName(const Title: WideString; Type_: AcamFileType; 
                                 Action: AcamFileAction; out FullName: WideString; 
                                 out FileName: WideString): WordBool; safecall;
    function Get_VBE: IDispatch; safecall;
    procedure Quit; safecall;
    function Get_Name: WideString; safecall;
    function Get_Path: WideString; safecall;
    function Get_FullName: WideString; safecall;
    function CreateTurnData: ITurnData; safecall;
    function CreateLaserData: ILaserData; safecall;
    function Get_ProgramLevel: AcamLevel; safecall;
    procedure OpenStepFile(const Name: WideString; Clear: WordBool); safecall;
    function Get_ApiVersion: Integer; safecall;
    function Run(const MacroName: WideString; Parm1: OleVariant; Parm2: OleVariant; 
                 Parm3: OleVariant; Parm4: OleVariant; Parm5: OleVariant; Parm6: OleVariant; 
                 Parm7: OleVariant; Parm8: OleVariant): OleVariant; safecall;
    function Authorise: WordBool; safecall;
    procedure RunParametricMacro(const MacroName: WideString); safecall;
    function Get_WindowState: AcamWindowState; safecall;
    procedure Set_WindowState(pVal: AcamWindowState); safecall;
    function Get_CommandNumber: Integer; safecall;
    function Get_ChangeNumber: Integer; safecall;
    function Get_InAParametricMacro: WordBool; safecall;
    function AuthoriseModeless(const FileName: WideString): WordBool; safecall;
    function Get_SpecialKey: Integer; safecall;
    procedure OpenExternalFile(const Name: WideString; const Type_: WideString; Clear: WordBool); safecall;
    function Get_MachiningDefaults: IMachiningDefaults; safecall;
    function Get_Online: WordBool; safecall;
    function SelectToolInLatheTurret(const Name: WideString; Turret: AcamLatheTurret; 
                                     Station: AcamLatheStation): IMillTool; safecall;
    function GetPostUserVariable(const Name: WideString): WideString; safecall;
    function Get_MaxNumberOfUndos: Integer; safecall;
    procedure Set_MaxNumberOfUndos(pVal: Integer); safecall;
    procedure SetUndoPoint; safecall;
    procedure Set_DisableUndo(pVal: WordBool); safecall;
    procedure SetUndoCommandName(const Name: WideString); safecall;
    function CreateThreadDefinition: IThreadDefinition; safecall;
    function CreateTempDrawing: IDrawing; safecall;
    function Get_Nesting: IDispatch; safecall;
    function GetPostAttributeCount: Integer; safecall;
    function GetPostAttributeName(Index: Integer): WideString; safecall;
    function GetPostAttributeNumber(Index: Integer): Integer; safecall;
    function Get_PreviewFlag: WordBool; safecall;
    procedure Set_PreviewFlag(pVal: WordBool); safecall;
    function Get_IsAlphaNest: WordBool; safecall;
    function Get_IsAlphaCad: WordBool; safecall;
    procedure EnableAddIn(const FileName: WideString; Enable: WordBool); safecall;
    procedure LoadAddIn(const FileName: WideString); safecall;
    function Get_MillMachiningStyles: IMillStyles; safecall;
    function CreateLeadData: ILeadData; safecall;
    function CreateMillStyle: IMillStyle; safecall;
    procedure OpenGeometryMacro(const MacroName: WideString); safecall;
    procedure SetGeometryMacroVariable(const Name: WideString; Value: OleVariant); safecall;
    procedure RunGeometryMacro; safecall;
    procedure CloseGeometryMacro; safecall;
    function Get_DisableUndo: WordBool; safecall;
    function Get_PostConfigure: IPostConfigure; safecall;
    procedure OpenVBAProject(const Name: WideString); safecall;
    procedure OpenVBAPost(const Name: WideString); safecall;
    function Get_AlphacamVersion: IVersionInformation; safecall;
    function Get_FileVersion(const FileName: WideString): IVersionInformation; safecall;
    function GetCurrentToolInLatheTurret(Turret: AcamLatheTurret; Station: AcamLatheStation): IMillTool; safecall;
    function Get_License: ILicense; safecall;
    procedure SelectPostModuleInThisVBAProject(const ModuleName: WideString); safecall;
    procedure SetProcessAffinityMask(ProcessAffinityMask: Integer); safecall;
    function AuthoriseCheck(const FileName: WideString): WordBool; safecall;
    procedure UnAuthorise; safecall;
    procedure OpenStepFileEx(const Name: WideString; Clear: WordBool; TransType: AcamStepTranslator); safecall;
    procedure DumpMenuItems(const FileName: WideString); safecall;
    function AuthoriseForCLS(const FileName: WideString; AccessCode: Integer): WordBool; safecall;
    function OpenTempDrawingOld(const Name: WideString): IDrawing; safecall;
    function OkToCopyAttribute(const Name: WideString): WordBool; safecall;
    procedure SetMessagePendingDelay(Val: Integer); safecall;
    function CreateUncopyableAttribute(const AttributeName: WideString): IUncopyableAttribute; safecall;
    function GetQueryFileName(const Title: WideString; Action: AcamFileAction; 
                              out FileName: WideString): WordBool; safecall;
    procedure SetV5Nesting(const DP: IDispatch); safecall;
    function Get_InAPICall: WordBool; safecall;
    function CreateLeadData3D: ILeadData3D; safecall;
    function Get_TempDrawings: IDrawings; safecall;
    function GetBitmapFromAlphacamFile(const FileName: WideString; out ImageName: WideString): WordBool; safecall;
    procedure OpenParametricSketch(const FileName: WideString; ShowRunPSDialog: WordBool); safecall;
    procedure OpenParametricSketchAtPosition(const FileName: WideString; ShowRunPSDialog: WordBool; 
                                             X: Double; Y: Double); safecall;
    function LoadParametricSketch(const FileName: WideString): IParametricSketch; safecall;
    procedure InsertParametricSketch(const pParametricSketch: IParametricSketch); safecall;
    procedure InsertParametricSketchAtPosition(const pParametricSketch: IParametricSketch; 
                                               X: Double; Y: Double); safecall;
    function Get_Initialised: WordBool; safecall;
    function AuthoriseForCLSEx(const FileName: WideString; AccessCode: Integer; Silent: WordBool): WordBool; safecall;
    function GetAlphaCamFileNameEx(const Title: WideString; Type_: AcamFileType; 
                                   Action: AcamFileAction; const StartFolder: WideString; 
                                   out FullName: WideString; out FileName: WideString): WordBool; safecall;
    function SelectMachiningStyle(const Title: WideString; out FullName: WideString; 
                                  out FileName: WideString): WordBool; safecall;
    function SplashShow(const XMLFileName: WideString): WordBool; safecall;
    procedure SplashClose; safecall;
    procedure SplashSetProgress(Percent: Integer; ProgressStep: Integer); safecall;
    procedure SplashRemoveTopMost; safecall;
    function Get_SystemDatPath: WideString; safecall;
    function Get_SystemDirPath: WideString; safecall;
    function CheckOEMKeyValid: WordBool; safecall;
    function Get_DrawingTemplateDefaultFilename: WideString; safecall;
    procedure Set_DrawingTemplateDefaultFilename(const FileName: WideString); safecall;
    function Get_DrawingTemplateLoadOnFileNew: WordBool; safecall;
    procedure Set_DrawingTemplateLoadOnFileNew(Load: WordBool); safecall;
    function CADFilesSupported(FileExtensionsOnly: WordBool): WideString; safecall;
    function Get_ApplicationOptions: IApplicationOptions; safecall;
    function Get_DisableAudibleAlerts: WordBool; safecall;
    property Visible: WordBool read Get_Visible write Set_Visible;
    property ActiveDrawing: IDrawing read Get_ActiveDrawing;
    property Application: IAlphaCamApp read Get_Application;
    property LicomdatPath: WideString read Get_LicomdatPath;
    property LicomdirPath: WideString read Get_LicomdirPath;
    property CadInputSettings: ICadInputSettings read Get_CadInputSettings;
    property Frame: IFrame read Get_Frame;
    property ProgramLetter: Smallint read Get_ProgramLetter;
    property PostFileName: WideString read Get_PostFileName;
    property VBE: IDispatch read Get_VBE;
    property Name: WideString read Get_Name;
    property Path: WideString read Get_Path;
    property FullName: WideString read Get_FullName;
    property ProgramLevel: AcamLevel read Get_ProgramLevel;
    property ApiVersion: Integer read Get_ApiVersion;
    property WindowState: AcamWindowState read Get_WindowState write Set_WindowState;
    property CommandNumber: Integer read Get_CommandNumber;
    property ChangeNumber: Integer read Get_ChangeNumber;
    property InAParametricMacro: WordBool read Get_InAParametricMacro;
    property SpecialKey: Integer read Get_SpecialKey;
    property MachiningDefaults: IMachiningDefaults read Get_MachiningDefaults;
    property Online: WordBool read Get_Online;
    property MaxNumberOfUndos: Integer read Get_MaxNumberOfUndos write Set_MaxNumberOfUndos;
    property DisableUndo: WordBool read Get_DisableUndo write Set_DisableUndo;
    property Nesting: IDispatch read Get_Nesting;
    property PreviewFlag: WordBool read Get_PreviewFlag write Set_PreviewFlag;
    property IsAlphaNest: WordBool read Get_IsAlphaNest;
    property IsAlphaCad: WordBool read Get_IsAlphaCad;
    property MillMachiningStyles: IMillStyles read Get_MillMachiningStyles;
    property PostConfigure: IPostConfigure read Get_PostConfigure;
    property AlphacamVersion: IVersionInformation read Get_AlphacamVersion;
    property FileVersion[const FileName: WideString]: IVersionInformation read Get_FileVersion;
    property License: ILicense read Get_License;
    property InAPICall: WordBool read Get_InAPICall;
    property TempDrawings: IDrawings read Get_TempDrawings;
    property Initialised: WordBool read Get_Initialised;
    property SystemDatPath: WideString read Get_SystemDatPath;
    property SystemDirPath: WideString read Get_SystemDirPath;
    property DrawingTemplateDefaultFilename: WideString read Get_DrawingTemplateDefaultFilename write Set_DrawingTemplateDefaultFilename;
    property DrawingTemplateLoadOnFileNew: WordBool read Get_DrawingTemplateLoadOnFileNew write Set_DrawingTemplateLoadOnFileNew;
    property ApplicationOptions: IApplicationOptions read Get_ApplicationOptions;
    property DisableAudibleAlerts: WordBool read Get_DisableAudibleAlerts;
  end;

// *********************************************************************//
// DispIntf:  IAlphaCamAppDisp
// Flags:     (4560) Hidden Dual NonExtensible OleAutomation Dispatchable
// GUID:      {88A2FF74-4309-11D2-9861-00104B4AF281}
// *********************************************************************//
  IAlphaCamAppDisp = dispinterface
    ['{88A2FF74-4309-11D2-9861-00104B4AF281}']
    property Visible: WordBool dispid 1;
    property ActiveDrawing: IDrawing readonly dispid 2;
    property Application: IAlphaCamApp readonly dispid 3;
    property LicomdatPath: WideString readonly dispid 4;
    property LicomdirPath: WideString readonly dispid 5;
    property CadInputSettings: ICadInputSettings readonly dispid 6;
    property Frame: IFrame readonly dispid 7;
    procedure New; dispid 8;
    function OpenDrawing(const Name: WideString): IDrawing; dispid 9;
    procedure OpenIgesFile(const Name: WideString; Clear: WordBool; TransType: AcamIgesTranslator); dispid 10;
    procedure OpenDxfFile(const Name: WideString; Clear: WordBool); dispid 11;
    procedure OpenCadlFile(const Name: WideString; Clear: WordBool); dispid 12;
    procedure OpenVdaFile(const Name: WideString; Clear: WordBool); dispid 13;
    procedure OpenAnvilFile(const Name: WideString; Clear: WordBool); dispid 14;
    procedure OpenStlFile(const Name: WideString; Clear: WordBool); dispid 15;
    procedure SelectPost(const Name: WideString); dispid 16;
    procedure InputNcFile(const Name: WideString; Clear: WordBool; AsToolpaths: WordBool; 
                          LineByLine: WordBool; UseM06: WordBool); dispid 17;
    function CreateMillData: IMillData; dispid 18;
    function CreateTool: IMillTool; dispid 19;
    function SelectTool(const Name: WideString): IMillTool; dispid 20;
    function OpenTool(const Name: WideString): IMillTool; dispid 21;
    procedure SetPostUserVariable(const Name: WideString; const Value: WideString); dispid 22;
    function ShellAndWait(const Name: WideString): WordBool; dispid 23;
    function CreateWireData: IWireData; dispid 24;
    function OpenTempDrawing(const Name: WideString): IDrawing; dispid 25;
    function OpenTempDxfFile(const Name: WideString): IDrawing; dispid 26;
    property ProgramLetter: Smallint readonly dispid 27;
    property PostFileName: WideString readonly dispid 28;
    function GetCurrentTool: IMillTool; dispid 29;
    function GetAlphaCamFileName(const Title: WideString; Type_: AcamFileType; 
                                 Action: AcamFileAction; out FullName: WideString; 
                                 out FileName: WideString): WordBool; dispid 30;
    property VBE: IDispatch readonly dispid 31;
    procedure Quit; dispid 32;
    property Name: WideString readonly dispid 33;
    property Path: WideString readonly dispid 34;
    property FullName: WideString readonly dispid 35;
    function CreateTurnData: ITurnData; dispid 36;
    function CreateLaserData: ILaserData; dispid 37;
    property ProgramLevel: AcamLevel readonly dispid 38;
    procedure OpenStepFile(const Name: WideString; Clear: WordBool); dispid 39;
    property ApiVersion: Integer readonly dispid 40;
    function Run(const MacroName: WideString; Parm1: OleVariant; Parm2: OleVariant; 
                 Parm3: OleVariant; Parm4: OleVariant; Parm5: OleVariant; Parm6: OleVariant; 
                 Parm7: OleVariant; Parm8: OleVariant): OleVariant; dispid 41;
    function Authorise: WordBool; dispid 42;
    procedure RunParametricMacro(const MacroName: WideString); dispid 43;
    property WindowState: AcamWindowState dispid 44;
    property CommandNumber: Integer readonly dispid 45;
    property ChangeNumber: Integer readonly dispid 46;
    property InAParametricMacro: WordBool readonly dispid 47;
    function AuthoriseModeless(const FileName: WideString): WordBool; dispid 48;
    property SpecialKey: Integer readonly dispid 49;
    procedure OpenExternalFile(const Name: WideString; const Type_: WideString; Clear: WordBool); dispid 50;
    property MachiningDefaults: IMachiningDefaults readonly dispid 51;
    property Online: WordBool readonly dispid 52;
    function SelectToolInLatheTurret(const Name: WideString; Turret: AcamLatheTurret; 
                                     Station: AcamLatheStation): IMillTool; dispid 53;
    function GetPostUserVariable(const Name: WideString): WideString; dispid 54;
    property MaxNumberOfUndos: Integer dispid 55;
    procedure SetUndoPoint; dispid 56;
    property DisableUndo: WordBool dispid 57;
    procedure SetUndoCommandName(const Name: WideString); dispid 58;
    function CreateThreadDefinition: IThreadDefinition; dispid 59;
    function CreateTempDrawing: IDrawing; dispid 60;
    property Nesting: IDispatch readonly dispid 61;
    function GetPostAttributeCount: Integer; dispid 62;
    function GetPostAttributeName(Index: Integer): WideString; dispid 63;
    function GetPostAttributeNumber(Index: Integer): Integer; dispid 64;
    property PreviewFlag: WordBool dispid 65;
    property IsAlphaNest: WordBool readonly dispid 66;
    property IsAlphaCad: WordBool readonly dispid 67;
    procedure EnableAddIn(const FileName: WideString; Enable: WordBool); dispid 68;
    procedure LoadAddIn(const FileName: WideString); dispid 69;
    property MillMachiningStyles: IMillStyles readonly dispid 70;
    function CreateLeadData: ILeadData; dispid 71;
    function CreateMillStyle: IMillStyle; dispid 72;
    procedure OpenGeometryMacro(const MacroName: WideString); dispid 73;
    procedure SetGeometryMacroVariable(const Name: WideString; Value: OleVariant); dispid 74;
    procedure RunGeometryMacro; dispid 75;
    procedure CloseGeometryMacro; dispid 76;
    property PostConfigure: IPostConfigure readonly dispid 77;
    procedure OpenVBAProject(const Name: WideString); dispid 78;
    procedure OpenVBAPost(const Name: WideString); dispid 79;
    property AlphacamVersion: IVersionInformation readonly dispid 80;
    property FileVersion[const FileName: WideString]: IVersionInformation readonly dispid 81;
    function GetCurrentToolInLatheTurret(Turret: AcamLatheTurret; Station: AcamLatheStation): IMillTool; dispid 82;
    property License: ILicense readonly dispid 83;
    procedure SelectPostModuleInThisVBAProject(const ModuleName: WideString); dispid 84;
    procedure SetProcessAffinityMask(ProcessAffinityMask: Integer); dispid 85;
    function AuthoriseCheck(const FileName: WideString): WordBool; dispid 86;
    procedure UnAuthorise; dispid 87;
    procedure OpenStepFileEx(const Name: WideString; Clear: WordBool; TransType: AcamStepTranslator); dispid 88;
    procedure DumpMenuItems(const FileName: WideString); dispid 89;
    function AuthoriseForCLS(const FileName: WideString; AccessCode: Integer): WordBool; dispid 90;
    function OpenTempDrawingOld(const Name: WideString): IDrawing; dispid 91;
    function OkToCopyAttribute(const Name: WideString): WordBool; dispid 92;
    procedure SetMessagePendingDelay(Val: Integer); dispid 93;
    function CreateUncopyableAttribute(const AttributeName: WideString): IUncopyableAttribute; dispid 94;
    function GetQueryFileName(const Title: WideString; Action: AcamFileAction; 
                              out FileName: WideString): WordBool; dispid 95;
    procedure SetV5Nesting(const DP: IDispatch); dispid 96;
    property InAPICall: WordBool readonly dispid 97;
    function CreateLeadData3D: ILeadData3D; dispid 98;
    property TempDrawings: IDrawings readonly dispid 99;
    function GetBitmapFromAlphacamFile(const FileName: WideString; out ImageName: WideString): WordBool; dispid 100;
    procedure OpenParametricSketch(const FileName: WideString; ShowRunPSDialog: WordBool); dispid 101;
    procedure OpenParametricSketchAtPosition(const FileName: WideString; ShowRunPSDialog: WordBool; 
                                             X: Double; Y: Double); dispid 102;
    function LoadParametricSketch(const FileName: WideString): IParametricSketch; dispid 103;
    procedure InsertParametricSketch(const pParametricSketch: IParametricSketch); dispid 104;
    procedure InsertParametricSketchAtPosition(const pParametricSketch: IParametricSketch; 
                                               X: Double; Y: Double); dispid 105;
    property Initialised: WordBool readonly dispid 106;
    function AuthoriseForCLSEx(const FileName: WideString; AccessCode: Integer; Silent: WordBool): WordBool; dispid 107;
    function GetAlphaCamFileNameEx(const Title: WideString; Type_: AcamFileType; 
                                   Action: AcamFileAction; const StartFolder: WideString; 
                                   out FullName: WideString; out FileName: WideString): WordBool; dispid 108;
    function SelectMachiningStyle(const Title: WideString; out FullName: WideString; 
                                  out FileName: WideString): WordBool; dispid 109;
    function SplashShow(const XMLFileName: WideString): WordBool; dispid 110;
    procedure SplashClose; dispid 111;
    procedure SplashSetProgress(Percent: Integer; ProgressStep: Integer); dispid 112;
    procedure SplashRemoveTopMost; dispid 113;
    property SystemDatPath: WideString readonly dispid 114;
    property SystemDirPath: WideString readonly dispid 115;
    function CheckOEMKeyValid: WordBool; dispid 116;
    property DrawingTemplateDefaultFilename: WideString dispid 117;
    property DrawingTemplateLoadOnFileNew: WordBool dispid 118;
    function CADFilesSupported(FileExtensionsOnly: WordBool): WideString; dispid 119;
    property ApplicationOptions: IApplicationOptions readonly dispid 120;
    property DisableAudibleAlerts: WordBool readonly dispid 121;
  end;

// *********************************************************************//
// Interface: IDrawing
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {1A172592-4565-11D2-9866-00104B4AF281}
// *********************************************************************//
  IDrawing = interface(IDispatch)
    ['{1A172592-4565-11D2-9866-00104B4AF281}']
    function Get_Name: WideString; safecall;
    function Get_Path: WideString; safecall;
    function Get_FullName: WideString; safecall;
    function Get_ThreeDViews: WordBool; safecall;
    procedure Set_ThreeDViews(pVal: WordBool); safecall;
    function Get_QuickShading: WordBool; safecall;
    procedure Set_QuickShading(pVal: WordBool); safecall;
    function Get_FindXYTolerance: Double; safecall;
    procedure Set_FindXYTolerance(pVal: Double); safecall;
    function Get_Construction: WordBool; safecall;
    procedure Set_Construction(pVal: WordBool); safecall;
    function Get_Font: WideString; safecall;
    procedure Set_Font(const pVal: WideString); safecall;
    procedure ZoomAll; safecall;
    function GetFirstGeo: IPath; safecall;
    function GetLastGeo: IPath; safecall;
    function GetGeoCount: Integer; safecall;
    procedure AddBsplineSurfaceSW(Params: OleVariant; Extra: OleVariant); safecall;
    procedure AddBsplineCurveSW(Params: OleVariant); safecall;
    procedure CreateDefaultWorkVolume; safecall;
    procedure AddBsplineCurve2(Params: OleVariant); safecall;
    procedure AddBsplineSurface2(Params: OleVariant); safecall;
    procedure SetSurfaceFacets(Params: OleVariant); safecall;
    procedure SetSurfaceValidateLevel(Level: Integer); safecall;
    procedure SurfaceFromGeoSections; safecall;
    function SaveWmfFile(const Name: WideString; DrawAxes: WordBool; DrawBackground: WordBool): Smallint; safecall;
    procedure Save; safecall;
    procedure SaveAs(const Name: WideString); safecall;
    procedure InsertDrawing(const Name: WideString; X: Double; Y: Double; Z: Double); safecall;
    procedure ListNC; safecall;
    procedure OutputNC(const Name: WideString; OutputTo: AcamOutNc; VisibleOnly: WordBool); safecall;
    function Create3DPolyline(X: Double; Y: Double; Z: Double): IPolyLine; safecall;
    function Create2DGeometry(X: Double; Y: Double): IGeo2D; safecall;
    function CreateWorkPlane(X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                             Z2: Double; X3: Double; Y3: Double; Z3: Double): IWorkPlane; safecall;
    procedure SetWorkPlane(const Wp: IWorkPlane); safecall;
    function GetWorkPlane: IWorkPlane; safecall;
    procedure CancelWorkPlane; safecall;
    function GetFirstLayer: ILayer; safecall;
    function GetLayerCount: Integer; safecall;
    function GetLayer: ILayer; safecall;
    procedure SetLayer(const Layer: ILayer); safecall;
    function CreateLayer(const Name: WideString): ILayer; safecall;
    procedure Redraw; safecall;
    function UserSelectOneGeo(const Prompt: WideString): IPath; safecall;
    function UserSelectMultiGeos(const Prompt: WideString; Flags: Integer): WordBool; safecall;
    function CreateEllipse(Width: Double; Height: Double; NumQuads: Smallint; 
                           NumArcsPerQuad: Smallint; CenterX: Double; CenterY: Double): IPath; safecall;
    function CreateInvolute(BaseCircleDiameter: Double; NumQuads: Smallint; CenterX: Double; 
                            CenterY: Double): IPath; safecall;
    function CreatePolygon(Diameter: Double; NumSides: Integer; InsideCircle: WordBool; 
                           CenterX: Double; CenterY: Double): IPath; safecall;
    function Join: IPaths; safecall;
    procedure SetGeosSelected(Selected: WordBool); safecall;
    procedure DeleteSelected; safecall;
    function FindGeoAtPointL(X: Double; Y: Double): IPath; safecall;
    function CreateCircle(Diameter: Double; CenterX: Double; CenterY: Double): IPath; safecall;
    function CreateCircle2(Diameter: Double; CenterX: Double; CenterY: Double; CW: WordBool; 
                           StartDir: Double): IPath; safecall;
    function Create2DLine(X1: Double; Y1: Double; X2: Double; Y2: Double): IPath; safecall;
    function CreateText(const Text: WideString; X: Double; Y: Double; Height: Double): IPaths; safecall;
    function CreateRectangle(X1: Double; Y1: Double; X2: Double; Y2: Double): IPath; safecall;
    function CreateCadGeometry: IGeoCad; safecall;
    function CreateNestData(const FileName: WideString): IDispatch; safecall;
    function CreateMaterial: IMaterial; safecall;
    procedure SetMaterial(const Material: IMaterial); safecall;
    function GetMaterial: IMaterial; safecall;
    procedure SelectMaterial(const Name: WideString); safecall;
    procedure SetXORMode(On_: WordBool); safecall;
    procedure MoveTo(X: Double; Y: Double; Z: Double); safecall;
    procedure DrawTo(X: Double; Y: Double; Z: Double); safecall;
    procedure DrawCrossHairs(X: Double; Y: Double; Z: Double); safecall;
    function GetPickPointX: Double; safecall;
    function GetPickPointY: Double; safecall;
    function GetPickElem: IElement; safecall;
    procedure RemoveCrossHairs; safecall;
    procedure Clear(Geometry: WordBool; Construction: WordBool; ToolPaths: WordBool; 
                    Dimensions: WordBool; Splines: WordBool; Surfaces: WordBool; 
                    UserLayers: WordBool; Text: WordBool); safecall;
    function GetFirstToolPath: IPath; safecall;
    function GetLastToolPath: IPath; safecall;
    function GetToolPathCount: Integer; safecall;
    function GetMaterialGeo(out TopZ: Double; out BottomZ: Double): IPath; safecall;
    function SetToolSideAuto(Type_: AcamAutoToolSide): WordBool; safecall;
    function UserSelectMultiToolPaths(const Prompt: WideString; Flags: Integer): WordBool; safecall;
    procedure SetToolPathsSelected(Selected: WordBool); safecall;
    procedure GetExtent(out X1: Double; out Y1: Double; out Z1: Double; out X2: Double; 
                        out Y2: Double; out Z2: Double); safecall;
    procedure ZoomToBox(X1: Double; Y1: Double; X2: Double; Y2: Double; MarginPerCent: Double); safecall;
    function GetNextGroupNumberForToolPaths: Smallint; safecall;
    function GetNextGroupNumberForGeometries: Smallint; safecall;
    function UserGet2DPoint(const Prompt: WideString; var X: Double; var Y: Double): AcamUser; safecall;
    function UserGet3DPoint(const Prompt: WideString; var X: Double; var Y: Double; var Z: Double): AcamUser; safecall;
    function GetAreaOfSelectedToolPaths(HatchColor: AcamColor): Double; safecall;
    function GetAreaOfSelectedGeometries(HatchColor: AcamColor): Double; safecall;
    function Get_Materials: IMaterials; safecall;
    function CreatePathCollection: IPaths; safecall;
    function Get_Geometries: IPaths; safecall;
    function Get_ToolPaths: IPaths; safecall;
    procedure UpdateRapids; safecall;
    function UserSelectOneToolPath(const Prompt: WideString): IPath; safecall;
    function UserSelectMultiGeosCollection(const Prompt: WideString; Flags: Integer): IPaths; safecall;
    function Get_WorkPlanes: IWorkPlanes; safecall;
    function Get_Layers: ILayers; safecall;
    function Get_UserAction: AcamUser; safecall;
    function GetNestInformation: IDispatch; safecall;
    function Get_Operations: IOperations; safecall;
    function Get_Options: IDrawingOptions; safecall;
    function AutoClose(X: Double; Y: Double; GapTolerance: Double): IPath; safecall;
    function CreateTextAlongPath(const Text: WideString; const Path: IPath; 
                                 Justify: AcamJustifyType; Height: Double; CharacterGap: Double): IPaths; safecall;
    function CreateFastGeometry: IFastGeometry; safecall;
    procedure OrderSelectedGeometries(const FirstPath: IPath); safecall;
    function GetSheetDatabase: IDispatch; safecall;
    procedure OrderManual(const Ordered: IPaths); safecall;
    function Get_Dimension: IDimension; safecall;
    function Get_Tmat(i: Smallint): Double; safecall;
    function Get_Splines: ISplines; safecall;
    function UserSelectOneSpline(const Prompt: WideString): ISpline; safecall;
    function UserSelectMultiSplines(const Prompt: WideString; Flags: Integer): WordBool; safecall;
    procedure PrintOut(DrawAxes: WordBool; Mono: WordBool; Orientation: AcamOrient; 
                       Scale: OleVariant); safecall;
    function Get_Surfaces: ISurfaces; safecall;
    function UserSelectOneSurface(const Prompt: WideString): ISurface; safecall;
    function UserSelectMultiSurfaces(const Prompt: WideString; Flags: Integer): WordBool; safecall;
    function Get_BackgroundColor: AcamColor; safecall;
    procedure Set_BackgroundColor(pVal: AcamColor); safecall;
    function SaveDxfFile(const Name: WideString; VisibleOnly: WordBool; DecimalPlaces: Smallint): Smallint; safecall;
    function SaveIgesFile(const Name: WideString; VisibleOnly: WordBool; Units: AcamUnits): Smallint; safecall;
    procedure Init3DPane(out Left: Integer; out Top: Integer; out Right: Integer; 
                         out Bottom: Integer; out Hwnd: Integer); safecall;
    procedure Set_Bold(Param1: WordBool); safecall;
    procedure Set_Italic(Param1: WordBool); safecall;
    function Get_ScreenUpdating: WordBool; safecall;
    procedure Set_ScreenUpdating(pVal: WordBool); safecall;
    function CreateSurfaceRevolution(X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                                     Z2: Double; StartAngle: Double; EndAngle: Double; 
                                     const CrossSection: IDispatch; Tolerance: Double): ISurface; safecall;
    function CreateSurfaceRuled(const StartSection: IDispatch; const EndSection: IDispatch; 
                                Tolerance: Double): ISurface; safecall;
    procedure ProjectGeometriesToSurfaces(StepLength: Double; Tolerance: Double; 
                                          Direction: AcamProjectDirection); safecall;
    procedure ProjectToolPathsToSurfaces(StepLength: Double; Tolerance: Double; 
                                         Direction: AcamProjectDirection; Axis: AcamAxis; 
                                         ToolAngle: AcamProjectToolAngle; 
                                         ProjectPoint: AcamProjectPoint); safecall;
    procedure ProjectGeometriesToWorkPlane(const Wp: IWorkPlane; StepLength: Double; 
                                           Tolerance: Double; Direction: AcamProjectDirection); safecall;
    procedure ProjectToolPathsToWorkPlane(const Wp: IWorkPlane; StepLength: Double; 
                                          Tolerance: Double; Direction: AcamProjectDirection; 
                                          Axis: AcamAxis; ToolAngle: AcamProjectToolAngle); safecall;
    procedure WrapToolPathsOnToSurfaces(StepLength: Double; Tolerance: Double; Axis: AcamAxis; 
                                        XRef: Double; YRef: Double; ZRef: Double); safecall;
    procedure WrapGeometriesOnToSurfaces(StepLength: Double; Tolerance: Double; XRef: Double; 
                                         YRef: Double; ZRef: Double); safecall;
    function SaveEmfFile(const Name: WideString; DrawAxes: WordBool; DrawBackground: WordBool): Smallint; safecall;
    procedure CreateDefaultMaterialGeo; safecall;
    function UserSelectMultiObjects(const Prompt: WideString; Flags: Integer): WordBool; safecall;
    function UserSelectOnePath(const Prompt: WideString): IPath; safecall;
    function AddBsplineSurface3(Params: OleVariant): ISurface; safecall;
    function CreateEllipsePartial(Width: Double; Height: Double; NumQuads: Smallint; 
                                  NumArcsPerQuad: Smallint; CenterX: Double; CenterY: Double; 
                                  StartParam: Double; EndParam: Double): IPath; safecall;
    function SectionSTL(StartDistance: Double; Step: Double): ILayers; safecall;
    function SectionSurfacesUsingGuideLine(const GuideLine: IPath; Step: Double): IPaths; safecall;
    function SectionGeometryUsingWorkPlane(const Wp: IWorkPlane; CircleDiameter: Double): ILayer; safecall;
    function UserGet2DPointWithRubberBand(const Prompt: WideString; Type_: AcamRubberBandType; 
                                          X1: Double; Y1: Double; X2: Double; Y2: Double; 
                                          var X: Double; var Y: Double): AcamUser; safecall;
    function Get_Attribute(const Index: WideString): OleVariant; safecall;
    procedure Set_Attribute(const Index: WideString; pVal: OleVariant); safecall;
    function Get_Text: ITexts; safecall;
    function CreateText2(const Text: WideString; X: Double; Y: Double; Height: Double): IText; safecall;
    function CreateTextAlongPath2(const Text: WideString; const Path: IPath; 
                                  Justify: AcamJustifyType; Height: Double; CharacterGap: Double): IText; safecall;
    function HatchPoint(X: Double; Y: Double; Style: AcamHatchStyle; Angle: Double; 
                        Spacing: Double; SpacePercent: Double; GapTolerance: Double): IPaths; safecall;
    function HatchPath(const Path: IPath; Style: AcamHatchStyle; Angle: Double; Spacing: Double; 
                       SpacePercent: Double): IPaths; safecall;
    function Get_IsoViewPort(i: Smallint): Double; safecall;
    procedure Set_DrawingColor(Param1: AcamColor); safecall;
    function Get_DrawingArcTolerance: Double; safecall;
    function GetAttributeCount: Integer; safecall;
    function GetAttributeName(Index: Integer): WideString; safecall;
    function UserGet2DPointWithCallBack(const Prompt: WideString; const Function_: WideString; 
                                        var X: Double; var Y: Double): AcamUser; safecall;
    function Get_TmatForWindow(Window: AcamWindow; i: Smallint): Double; safecall;
    procedure RestrictWindowDrawing(Window: AcamWindow); safecall;
    function Get_ActiveWindow: AcamWindow; safecall;
    procedure Set_ActiveWindow(pVal: AcamWindow); safecall;
    function Get_FirstWindow: AcamWindow; safecall;
    function Get_LastWindow: AcamWindow; safecall;
    procedure SetSnapMode(Snap: AcamSnap; Sticky: WordBool; MustSnap: WordBool); safecall;
    function CreateSurfaceSwept2(const StartSection: IDispatch; const CurveOfSweep: IDispatch; 
                                 Tolerance: Double; RotateSections: WordBool): ISurface; safecall;
    function CreateSurfaceSwept3(const StartSection: IDispatch; const CurveOfSweep: IDispatch; 
                                 const FinishSection: IDispatch; Tolerance: Double; 
                                 RotateSections: WordBool): ISurface; safecall;
    function CreateSurfaceCoons3(const Edge1: IDispatch; const Edge2: IDispatch; 
                                 const Edge3: IDispatch; Tolerance: Double): ISurface; safecall;
    function CreateSurfaceCoons4(const Edge1: IDispatch; const Edge2: IDispatch; 
                                 const Edge3: IDispatch; const Edge4: IDispatch; Tolerance: Double): ISurface; safecall;
    function CreateSurfaceFillet(const Surface1: ISurface; const Surface2: ISurface; 
                                 StartX: Double; StartY: Double; StartZ: Double; 
                                 StartRadius: Double; EndRadius: Double; StepLength: Double): ISurface; safecall;
    procedure CreateSurfaceTriCornerFillet(const Surface1: ISurface; const Surface2: ISurface; 
                                           const Surface3: ISurface; Start1X: Double; 
                                           Start1Y: Double; Start1Z: Double; Start2X: Double; 
                                           Start2Y: Double; Start2Z: Double; Start3X: Double; 
                                           Start3Y: Double; Start3Z: Double; Radius: Double; 
                                           StepLength: Double); safecall;
    function Get_OperationsForTurret(Turret: AcamLatheTurret; Station: AcamLatheStation): IOperations; safecall;
    function CreateWorkPlaneDeveloped(const LineElem: IElement): IWorkPlane; safecall;
    function CreateWorkPlaneFromZAxis(X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                                      Z2: Double): IWorkPlane; safecall;
    procedure Set_DrawingLineStyle(Param1: AcamLineStyle); safecall;
    function Get_PickTolerance: Double; safecall;
    procedure DrawToQuick(X: Double; Y: Double; Z: Double); safecall;
    procedure StartDrawToQuick; safecall;
    procedure FinishDrawToQuick; safecall;
    function UserSelectMultiText(const Prompt: WideString; Flags: Integer): WordBool; safecall;
    function UserSelectMultiAddinObjects(const Prompt: WideString; Flags: Integer): WordBool; safecall;
    procedure DeleteAttribute(const Index: WideString); safecall;
    procedure Undo; safecall;
    procedure StartDrawingInDC(Hdc: Integer; XPixelLeft: Integer; YPixelTop: Integer; 
                               XPixelRight: Integer; YPixelBottom: Integer; XUserMin: Double; 
                               YUserMin: Double; XUserMax: Double; YUserMax: Double); safecall;
    procedure StopDrawingInDC; safecall;
    procedure AddToRecentFileList; safecall;
    function Get_Modified: WordBool; safecall;
    procedure Set_Modified(pVal: WordBool); safecall;
    procedure Set_DrawingColorRGB(Param1: OLE_COLOR); safecall;
    function Get_BackgroundColorRGB: OLE_COLOR; safecall;
    procedure Set_BackgroundColorRGB(pVal: OLE_COLOR); safecall;
    function CreateTextCollection: ITexts; safecall;
    function Get_OutputNCStatus: Smallint; safecall;
    function Get_ThreeDViewsDividerX: Smallint; safecall;
    procedure Set_ThreeDViewsDividerX(pVal: Smallint); safecall;
    function Get_ThreeDViewsDividerY: Smallint; safecall;
    procedure Set_ThreeDViewsDividerY(pVal: Smallint); safecall;
    function Get_STLFacets: OleVariant; safecall;
    function Get_SolidFacets(const SolidName: WideString; Tolerance: Double): OleVariant; safecall;
    function UserSelectOneAddinObject(const Prompt: WideString; Flags: Integer): WordBool; safecall;
    function Get_SnapMode: AcamSnap; safecall;
    function UserSelectOneGeoOrSpline(const Prompt: WideString): IDispatch; safecall;
    procedure DrawToArc(X: Double; Y: Double; Z: Double; XCenter: Double; YCenter: Double; 
                        CW: WordBool); safecall;
    procedure SetXORAnyColorMode(On_: WordBool); safecall;
    procedure Set_HideEditBoxes(pVal: WordBool); safecall;
    function Get_Temp: WordBool; safecall;
    procedure SetISOViewDirection(X: Double; Y: Double; Z: Double); safecall;
    procedure RotateISOViewX(Angle: Double); safecall;
    procedure RotateISOViewY(Angle: Double); safecall;
    procedure RotateISOViewZ(Angle: Double); safecall;
    function Get_HideEditBoxes: WordBool; safecall;
    function Get_DrawSolidAsWireFrame: WordBool; safecall;
    procedure Set_DrawSolidAsWireFrame(pVal: WordBool); safecall;
    function UserGet3DPointWithCallBack(const Prompt: WideString; const Function_: WideString; 
                                        var X: Double; var Y: Double; var Z: Double): AcamUser; safecall;
    function Get_Id: Integer; safecall;
    procedure ZoomToElement(const Elem: IElement); safecall;
    procedure ZoomToPath(const Path: IPath); safecall;
    procedure Set_EnableSnap(Param1: WordBool); safecall;
    function Get_ColorRGB(Index: AcamColorIndex): OLE_COLOR; safecall;
    procedure SaveObjectForUndo; safecall;
    function Get_ViewWindows: IViewWindows; safecall;
    function UserSelectMultiGeosCollection2(const Prompt: WideString; Flags: Integer): IPaths; safecall;
    procedure SaveStlFile(const Name: WideString; Type_: AcamSTLType; Tolerance: Double); safecall;
    function CreateSurfaceFlat(const Boundary: IPath): ISurface; safecall;
    function CreateSurfaceExtruded(const Section: IPath; ExtrudeDistance: Double): ISurfaces; safecall;
    procedure MirrorSelectedInWorkPlane(const WorkPlane: IWorkPlane; KeepOriginal: WordBool); safecall;
    procedure RedrawShadedViews; safecall;
    procedure Refresh; safecall;
    function Get_BackgroundColorShadingRGB: OLE_COLOR; safecall;
    procedure Set_BackgroundColorShadingRGB(pVal: OLE_COLOR); safecall;
    procedure Set_AddInWillHandleSnap(Param1: WordBool); safecall;
    function CreateSurfaceFlat2(const Boundaries: IPaths): ISurface; safecall;
    function UserSelectMultiAddinObjects2(const Prompt: WideString; Flags: Integer; 
                                          const AddinFileName: WideString): WordBool; safecall;
    procedure Set_ShowSelection(Param1: WordBool); safecall;
    function Get_CurrentViewWindow: IViewWindow; safecall;
    function ProjectGeometriesToSurfaces2(StepLength: Double; Tolerance: Double; 
                                          Direction: AcamProjectDirection): IPaths; safecall;
    function UserSelectOneElement(const Prompt: WideString; out Path: IPath): IElement; safecall;
    function SurfaceFromGeoSections2(Tolerance: Double): ISurface; safecall;
    function GetClosestSurfacePoint(X: Double; Y: Double; Z: Double; out ClosestSurface: ISurface; 
                                    out XP: Double; out YP: Double; out ZP: Double; out S: Double; 
                                    out T: Double): WordBool; safecall;
    function Get_STLInterface: IDispatch; safecall;
    function Get_SolidInterface: IDispatch; safecall;
    function Get_ParametricInterface: IDispatch; safecall;
    function Get_Clamps: IClamps; safecall;
    function Get_SolidParts: ISolidParts; safecall;
    function GetNextGroupNumberForSurfaces: Smallint; safecall;
    function Get_Workpieces: IWorkpieces; safecall;
    function Get_Workpiece: IWorkpiece; safecall;
    function Get_App: IAlphaCamApp; safecall;
    function UserSelectOneClamp(const Prompt: WideString): IClamp; safecall;
    procedure SaveAsEx(const Name: WideString; Version: AcamSaveAsVersion); safecall;
    procedure ClampsSetInitialPositions; safecall;
    function CreateWorkPlaneSubSpindle: IWorkPlane; safecall;
    procedure SetSubSpindleShift(ZShift: Double); safecall;
    function GetSubSpindleWorkPlane: IWorkPlane; safecall;
    function UserSelectMultiGeos2(const Prompt: WideString; Flags: Integer; ExtraFlags: Integer): WordBool; safecall;
    function CreateSplineCollection: ISplines; safecall;
    function Get_MachineConfiguration: IMachineConfiguration; safecall;
    function Get_MachineComponents: IMachineComponents; safecall;
    function Get_SnapData: ISnapData; safecall;
    function Get_SolidSimulationInterface: IDispatch; safecall;
    function Get_GeoUtilitiesInterface: IDispatch; safecall;
    function Get_LatheMachineConfiguration: ILatheMachineConfiguration; safecall;
    function Get_SimulationType: AcamSimulationType; safecall;
    function Get_SolidSimulationStatus: AcamSolidSimulationStatus; safecall;
    function GetNextOpGroupNumber: Integer; safecall;
    function Get_R2V: IR2V; safecall;
    function Get_SuppressUpdateRapids: WordBool; safecall;
    procedure Set_SuppressUpdateRapids(pVal: WordBool); safecall;
    procedure AutoScale; safecall;
    procedure WrapAroundGeometry(const Profile: IPath; StepLength: Double; Tolerance: Double; 
                                 XRef: Double; YRef: Double; ZRef: Double; DeleteOriginal: WordBool); safecall;
    function SolidSimulation(ShowTools: WordBool): AcamSolidSimulationResult; safecall;
    function Get_SolidSimulationStopOnClash: WordBool; safecall;
    procedure Set_SolidSimulationStopOnClash(pVal: WordBool); safecall;
    function Get_SimulationAnimateWPMoves: AcamAnimateWPMoves; safecall;
    procedure Set_SimulationAnimateWPMoves(pVal: AcamAnimateWPMoves); safecall;
    procedure CloseSolidSimulation; safecall;
    function UserSelectMultiObjects2(const Prompt: WideString; Flags: Integer; ExtraFlags: Integer): WordBool; safecall;
    procedure SaveObjectForUndoEx(const Part: ISolidPart); safecall;
    procedure SaveStlBinaryFile(const Name: WideString; Type_: AcamSTLType; Tolerance: Double); safecall;
    procedure SetSolidPartAsStock(const Part: ISolidPart; Type_: AcamStockType); safecall;
    procedure Redo; safecall;
    procedure SaveGeometryObjectForUndo; safecall;
    function Get_BackgroundColorShadingTop: OLE_COLOR; safecall;
    procedure Set_BackgroundColorShadingTop(pVal: OLE_COLOR); safecall;
    function Get_BackgroundColorShadingBottom: OLE_COLOR; safecall;
    procedure Set_BackgroundColorShadingBottom(pVal: OLE_COLOR); safecall;
    function Get_BackgroundColorShadingGradient: WordBool; safecall;
    procedure Set_BackgroundColorShadingGradient(pVal: WordBool); safecall;
    function Get_BackgroundColorWireTop: OLE_COLOR; safecall;
    procedure Set_BackgroundColorWireTop(pVal: OLE_COLOR); safecall;
    function Get_BackgroundColorWireBottom: OLE_COLOR; safecall;
    procedure Set_BackgroundColorWireBottom(pVal: OLE_COLOR); safecall;
    function Get_BackgroundColorWireGradient: WordBool; safecall;
    procedure Set_BackgroundColorWireGradient(pVal: WordBool); safecall;
    function RunQuery(const FileName: WideString): Integer; safecall;
    function OrderWorkPlanes(RotateAbout: AcamOrderWPRotateAbout; 
                             FiveAxisControl: AcamOrderWP5AxisControl; CWOrder: WordBool; 
                             CWTilt: WordBool; ReOrderToolpaths: WordBool; 
                             OnlyPlanesWithToolPaths: WordBool; ClearEmptyWorkPlanes: WordBool): Integer; safecall;
    procedure OrderToolPathsInNestedSheets; safecall;
    procedure MovePart(X: Double; Y: Double; Z: Double); safecall;
    procedure RotatePart(Angle: Double; X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                         Z2: Double); safecall;
    function CreateAlphacamObjectsCollection: IAlphacamObjects; safecall;
    function CreateWorkPlaneBestFitPlane: IWorkPlane; safecall;
    procedure SaveExternalFile(const Name: WideString; const Type_: WideString); safecall;
    procedure SavePreviewImage(const FileName: WideString; ImageType: AcamPreviewImageType; 
                               Width: Integer; Height: Integer; View: AcamView; Shading: WordBool; 
                               Quality: Integer); safecall;
    function UserSelectOneAddinObject2(const Prompt: WideString; Flags: Integer; 
                                       const AddinFileName: WideString): WordBool; safecall;
    procedure SaveExternalFileEx(const Name: WideString; const Type_: WideString; 
                                 Filter: AcamSaveFilter); safecall;
    function Get_SaveFilter: AcamSaveFilter; safecall;
    function SaveEmfFileEx(const Name: WideString; DrawAxes: WordBool; DrawBackground: WordBool; 
                           AutoScale: WordBool; X1: Double; Y1: Double; X2: Double; Y2: Double; 
                           MarginPerCent: Double): Smallint; safecall;
    function SaveWmfFileEx(const Name: WideString; DrawAxes: WordBool; DrawBackground: WordBool; 
                           AutoScale: WordBool; X1: Double; Y1: Double; X2: Double; Y2: Double; 
                           MarginPerCent: Double): Smallint; safecall;
    procedure SetRotationForSelectedSolids(Angle: Double; X1: Double; Y1: Double; Z1: Double; 
                                           X2: Double; Y2: Double; Z2: Double); safecall;
    procedure SetShiftForSelectedSolids(X: Double; Y: Double; Z: Double); safecall;
    procedure ClearEx(Geometry: WordBool; Construction: WordBool; ToolPaths: WordBool; 
                      Dimensions: WordBool; Splines: WordBool; Surfaces: WordBool; 
                      UserLayers: WordBool; Text: WordBool; Solid: WordBool; STL: WordBool); safecall;
    procedure SavePreviewImageEx(const FileName: WideString; ImageType: AcamPreviewImageType; 
                                 Width: Integer; Height: Integer; View: AcamView; 
                                 Shading: WordBool; Quality: Integer; DrawAxes: WordBool); safecall;
    function CreateShadedBall(RadiusMM: Double; ColourRGB: OLE_COLOR): IShadedBall; safecall;
    function Get_ToolTurrets: IToolTurrets; safecall;
    function Get_RapidManagerEnable: WordBool; safecall;
    function Get_RapidManagerSafeRapidLevel: Double; safecall;
    procedure SetRapidManager(Enable: WordBool; SafeRapidLevel: Double); safecall;
    function Get_UserAbortType: AcamUserAbortType; safecall;
    procedure Set_UserAbortType(pVal: AcamUserAbortType); safecall;
    procedure OutputNCEx(const Name: WideString; OutputTo: AcamOutNc; VisibleOnly: WordBool; 
                         ShowErrors: WordBool); safecall;
    function Get_OutputNCExErrorCode: Integer; safecall;
    function Get_MultiDrillUnit: IMultiDrillUnit; safecall;
    function OpenMultiDrillUnit(const FileName: WideString): IMultiDrillUnit; safecall;
    procedure ExpandOperations; safecall;
    procedure CollapseOperations; safecall;
    procedure UndoWithNoRedo; safecall;
    function CreateSurfaceCollection: ISurfaces; safecall;
    procedure Transform2DSelected; safecall;
    procedure MoveNestedSheetAndPartsToDrawing(const SheetPath: IPath; const NewDrawing: IDrawing; 
                                               CopyBeforeMove: WordBool); safecall;
    function Get_HasPanelingSheets: WordBool; safecall;
    procedure SimplifySTL(SimplifyPercentage: Double; ToleranceScaleFactor: Double; 
                          KeepOriginal: WordBool); safecall;
    function Get_SaveExternalFileExTolerance: Double; safecall;
    procedure Set_SaveExternalFileExTolerance(pTol: Double); safecall;
    function GetGeosFrom(Index: Integer): IPaths; safecall;
    function GetToolPathsFrom(Index: Integer): IPaths; safecall;
    function GetSplinesFrom(Index: Integer): ISplines; safecall;
    function Get_SimulationStopOnProgramStop: WordBool; safecall;
    procedure Set_SimulationStopOnProgramStop(pVal: WordBool); safecall;
    function SaveSolidParts(const OutputDirectory: WideString; const BaseFilename: WideString; 
                            FilenameModifier: AcamSolidPartFilenameModifier; Align: WordBool; 
                            OverwriteExisting: WordBool; out Filenames: WideString): Integer; safecall;
    procedure SavePreviewImageNoMargin(const FileName: WideString; ImageType: AcamPreviewImageType; 
                                       Width: Integer; Height: Integer; View: AcamView; 
                                       Shading: WordBool; Quality: Integer; DrawAxes: WordBool); safecall;
    function CreateEllipsePartial2(Width: Double; Height: Double; NumQuads: Smallint; 
                                   Tolerance: Double; CenterX: Double; CenterY: Double; 
                                   StartParam: Double; EndParam: Double): IPath; safecall;
    function SaveEmfFileEx2(const Name: WideString; DrawAxes: WordBool; DrawBackground: WordBool; 
                            AutoScale: WordBool; X1: Double; Y1: Double; X2: Double; Y2: Double; 
                            MarginPerCent: Double; View: AcamView; Width: Integer; Height: Integer): Smallint; safecall;
    function GetUpdatedStockSTL(const STLOutDir: WideString; const StockName: WideString; 
                                RapidResult: WordBool; ComplexityRatio: Double; Tolerance: Double): Integer; safecall;
    procedure SetSimulationSpeed(Speed: Single); safecall;
    procedure OutputSimulationDiskGuardVectors(const OutFileName: WideString; 
                                               BlockSimulator: WordBool); safecall;
    procedure LoadMachine(const FileName: WideString); safecall;
    procedure SaveMachine(const FileName: WideString); safecall;
    procedure ClearMachine; safecall;
    procedure OrderToolPathsInCurrentNestedSheetOrder; safecall;
    procedure SkewSelectedGeos(Corner: AcamSkewCorner; TargetX: Double; TargetY: Double); safecall;
    procedure SlantSelectedGeos(AngleDegrees: Double); safecall;
    function CreatePathsBuilder: IPathsBuilder; safecall;
    function Get_SimulationAnimateToolHomeMoves: WordBool; safecall;
    procedure Set_SimulationAnimateToolHomeMoves(pVal: WordBool); safecall;
    function CreateEdgesForSawing: IPaths; safecall;
    function GetQueryLayerNames(const FileName: WideString): WideString; safecall;
    function Get_SimulationToolLib: WideString; safecall;
    procedure Set_SimulationToolLib(const pVal: WideString); safecall;
    procedure BeforeNCSIMULCommand(NCVerification: AcamNCVerification; Flags: Integer); safecall;
    procedure AfterNCSIMULCommand; safecall;
    function CheckSimulationCollisions: WordBool; safecall;
    procedure GetSimulationWorkOffset(out X: Double; out Y: Double; out Z: Double); safecall;
    procedure SetSimulationWorkOffset(newX: Double; newY: Double; newZ: Double); safecall;
    function CreateSlot(X: Double; Y: Double; Length: Double; Radius: Double; Angle: Double): IPath; safecall;
    function GetWorkPlaneCount: Integer; safecall;
    procedure DeleteEmptyWorkPlanesFrom(Index: Integer); safecall;
    function Get_RapidManagerSafeRapidRadiusCylinder: Double; safecall;
    function Get_RapidManagerSafeRapidZ: WordBool; safecall;
    function Get_RapidManagerSafeRapidCylindrical: WordBool; safecall;
    procedure GetRapidManagerCylindricalAxis(out X1: Double; out Y1: Double; out Z1: Double; 
                                             out X2: Double; out Y2: Double; out Z2: Double); safecall;
    procedure SetRapidManagerZ(Enable: WordBool; SafeRapidLevel: Double; allowPlanar: WordBool); safecall;
    procedure SetRapidManagerCylindrical(Enable: WordBool; SafeRapidLevel: Double; 
                                         allowPlanar: WordBool; X1: Double; Y1: Double; Z1: Double; 
                                         X2: Double; Y2: Double; Z2: Double); safecall;
    procedure SetRapidManagerSpherical(Enable: WordBool; SafeRapidLevel: Double; 
                                       allowPlanar: WordBool; X1: Double; Y1: Double; Z1: Double); safecall;
    function Get_RapidManagerSafeRapidRadiusSphere: Double; safecall;
    function Get_RapidManagerSafeRapidSpherical: WordBool; safecall;
    procedure GetRapidManagerSphereCentrePoint(out X1: Double; out Y1: Double; out Z1: Double); safecall;
    procedure UpdateToolPaths; safecall;
    function CreateMin3DBoundingBox(FacetTolerance: Double; AutoAlign: WordBool): IPath; safecall;
    function Get_SolidSimulationInterface2: IDispatch; safecall;
    function GetPickPointZ: Double; safecall;
    function Get_HasSheets: WordBool; safecall;
    function GetNextGroupNumberForSawCannedCycle: Smallint; safecall;
    property Name: WideString read Get_Name;
    property Path: WideString read Get_Path;
    property FullName: WideString read Get_FullName;
    property ThreeDViews: WordBool read Get_ThreeDViews write Set_ThreeDViews;
    property QuickShading: WordBool read Get_QuickShading write Set_QuickShading;
    property FindXYTolerance: Double read Get_FindXYTolerance write Set_FindXYTolerance;
    property Construction: WordBool read Get_Construction write Set_Construction;
    property Font: WideString read Get_Font write Set_Font;
    property Materials: IMaterials read Get_Materials;
    property Geometries: IPaths read Get_Geometries;
    property ToolPaths: IPaths read Get_ToolPaths;
    property WorkPlanes: IWorkPlanes read Get_WorkPlanes;
    property Layers: ILayers read Get_Layers;
    property UserAction: AcamUser read Get_UserAction;
    property Operations: IOperations read Get_Operations;
    property Options: IDrawingOptions read Get_Options;
    property Dimension: IDimension read Get_Dimension;
    property Tmat[i: Smallint]: Double read Get_Tmat;
    property Splines: ISplines read Get_Splines;
    property Surfaces: ISurfaces read Get_Surfaces;
    property BackgroundColor: AcamColor read Get_BackgroundColor write Set_BackgroundColor;
    property Bold: WordBool write Set_Bold;
    property Italic: WordBool write Set_Italic;
    property ScreenUpdating: WordBool read Get_ScreenUpdating write Set_ScreenUpdating;
    property Attribute[const Index: WideString]: OleVariant read Get_Attribute write Set_Attribute;
    property Text: ITexts read Get_Text;
    property IsoViewPort[i: Smallint]: Double read Get_IsoViewPort;
    property DrawingColor: AcamColor write Set_DrawingColor;
    property DrawingArcTolerance: Double read Get_DrawingArcTolerance;
    property TmatForWindow[Window: AcamWindow; i: Smallint]: Double read Get_TmatForWindow;
    property ActiveWindow: AcamWindow read Get_ActiveWindow write Set_ActiveWindow;
    property FirstWindow: AcamWindow read Get_FirstWindow;
    property LastWindow: AcamWindow read Get_LastWindow;
    property OperationsForTurret[Turret: AcamLatheTurret; Station: AcamLatheStation]: IOperations read Get_OperationsForTurret;
    property DrawingLineStyle: AcamLineStyle write Set_DrawingLineStyle;
    property PickTolerance: Double read Get_PickTolerance;
    property Modified: WordBool read Get_Modified write Set_Modified;
    property DrawingColorRGB: OLE_COLOR write Set_DrawingColorRGB;
    property BackgroundColorRGB: OLE_COLOR read Get_BackgroundColorRGB write Set_BackgroundColorRGB;
    property OutputNCStatus: Smallint read Get_OutputNCStatus;
    property ThreeDViewsDividerX: Smallint read Get_ThreeDViewsDividerX write Set_ThreeDViewsDividerX;
    property ThreeDViewsDividerY: Smallint read Get_ThreeDViewsDividerY write Set_ThreeDViewsDividerY;
    property STLFacets: OleVariant read Get_STLFacets;
    property SolidFacets[const SolidName: WideString; Tolerance: Double]: OleVariant read Get_SolidFacets;
    property SnapMode: AcamSnap read Get_SnapMode;
    property HideEditBoxes: WordBool read Get_HideEditBoxes write Set_HideEditBoxes;
    property Temp: WordBool read Get_Temp;
    property DrawSolidAsWireFrame: WordBool read Get_DrawSolidAsWireFrame write Set_DrawSolidAsWireFrame;
    property Id: Integer read Get_Id;
    property EnableSnap: WordBool write Set_EnableSnap;
    property ColorRGB[Index: AcamColorIndex]: OLE_COLOR read Get_ColorRGB;
    property ViewWindows: IViewWindows read Get_ViewWindows;
    property BackgroundColorShadingRGB: OLE_COLOR read Get_BackgroundColorShadingRGB write Set_BackgroundColorShadingRGB;
    property AddInWillHandleSnap: WordBool write Set_AddInWillHandleSnap;
    property ShowSelection: WordBool write Set_ShowSelection;
    property CurrentViewWindow: IViewWindow read Get_CurrentViewWindow;
    property STLInterface: IDispatch read Get_STLInterface;
    property SolidInterface: IDispatch read Get_SolidInterface;
    property ParametricInterface: IDispatch read Get_ParametricInterface;
    property Clamps: IClamps read Get_Clamps;
    property SolidParts: ISolidParts read Get_SolidParts;
    property Workpieces: IWorkpieces read Get_Workpieces;
    property Workpiece: IWorkpiece read Get_Workpiece;
    property App: IAlphaCamApp read Get_App;
    property MachineConfiguration: IMachineConfiguration read Get_MachineConfiguration;
    property MachineComponents: IMachineComponents read Get_MachineComponents;
    property SnapData: ISnapData read Get_SnapData;
    property SolidSimulationInterface: IDispatch read Get_SolidSimulationInterface;
    property GeoUtilitiesInterface: IDispatch read Get_GeoUtilitiesInterface;
    property LatheMachineConfiguration: ILatheMachineConfiguration read Get_LatheMachineConfiguration;
    property SimulationType: AcamSimulationType read Get_SimulationType;
    property SolidSimulationStatus: AcamSolidSimulationStatus read Get_SolidSimulationStatus;
    property R2V: IR2V read Get_R2V;
    property SuppressUpdateRapids: WordBool read Get_SuppressUpdateRapids write Set_SuppressUpdateRapids;
    property SolidSimulationStopOnClash: WordBool read Get_SolidSimulationStopOnClash write Set_SolidSimulationStopOnClash;
    property SimulationAnimateWPMoves: AcamAnimateWPMoves read Get_SimulationAnimateWPMoves write Set_SimulationAnimateWPMoves;
    property BackgroundColorShadingTop: OLE_COLOR read Get_BackgroundColorShadingTop write Set_BackgroundColorShadingTop;
    property BackgroundColorShadingBottom: OLE_COLOR read Get_BackgroundColorShadingBottom write Set_BackgroundColorShadingBottom;
    property BackgroundColorShadingGradient: WordBool read Get_BackgroundColorShadingGradient write Set_BackgroundColorShadingGradient;
    property BackgroundColorWireTop: OLE_COLOR read Get_BackgroundColorWireTop write Set_BackgroundColorWireTop;
    property BackgroundColorWireBottom: OLE_COLOR read Get_BackgroundColorWireBottom write Set_BackgroundColorWireBottom;
    property BackgroundColorWireGradient: WordBool read Get_BackgroundColorWireGradient write Set_BackgroundColorWireGradient;
    property SaveFilter: AcamSaveFilter read Get_SaveFilter;
    property ToolTurrets: IToolTurrets read Get_ToolTurrets;
    property RapidManagerEnable: WordBool read Get_RapidManagerEnable;
    property RapidManagerSafeRapidLevel: Double read Get_RapidManagerSafeRapidLevel;
    property UserAbortType: AcamUserAbortType read Get_UserAbortType write Set_UserAbortType;
    property OutputNCExErrorCode: Integer read Get_OutputNCExErrorCode;
    property MultiDrillUnit: IMultiDrillUnit read Get_MultiDrillUnit;
    property HasPanelingSheets: WordBool read Get_HasPanelingSheets;
    property SaveExternalFileExTolerance: Double read Get_SaveExternalFileExTolerance write Set_SaveExternalFileExTolerance;
    property SimulationStopOnProgramStop: WordBool read Get_SimulationStopOnProgramStop write Set_SimulationStopOnProgramStop;
    property SimulationAnimateToolHomeMoves: WordBool read Get_SimulationAnimateToolHomeMoves write Set_SimulationAnimateToolHomeMoves;
    property SimulationToolLib: WideString read Get_SimulationToolLib write Set_SimulationToolLib;
    property RapidManagerSafeRapidRadiusCylinder: Double read Get_RapidManagerSafeRapidRadiusCylinder;
    property RapidManagerSafeRapidZ: WordBool read Get_RapidManagerSafeRapidZ;
    property RapidManagerSafeRapidCylindrical: WordBool read Get_RapidManagerSafeRapidCylindrical;
    property RapidManagerSafeRapidRadiusSphere: Double read Get_RapidManagerSafeRapidRadiusSphere;
    property RapidManagerSafeRapidSpherical: WordBool read Get_RapidManagerSafeRapidSpherical;
    property SolidSimulationInterface2: IDispatch read Get_SolidSimulationInterface2;
    property HasSheets: WordBool read Get_HasSheets;
  end;

// *********************************************************************//
// DispIntf:  IDrawingDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {1A172592-4565-11D2-9866-00104B4AF281}
// *********************************************************************//
  IDrawingDisp = dispinterface
    ['{1A172592-4565-11D2-9866-00104B4AF281}']
    property Name: WideString readonly dispid 1;
    property Path: WideString readonly dispid 2;
    property FullName: WideString readonly dispid 3;
    property ThreeDViews: WordBool dispid 4;
    property QuickShading: WordBool dispid 5;
    property FindXYTolerance: Double dispid 6;
    property Construction: WordBool dispid 7;
    property Font: WideString dispid 8;
    procedure ZoomAll; dispid 9;
    function GetFirstGeo: IPath; dispid 10;
    function GetLastGeo: IPath; dispid 11;
    function GetGeoCount: Integer; dispid 12;
    procedure AddBsplineSurfaceSW(Params: OleVariant; Extra: OleVariant); dispid 13;
    procedure AddBsplineCurveSW(Params: OleVariant); dispid 14;
    procedure CreateDefaultWorkVolume; dispid 15;
    procedure AddBsplineCurve2(Params: OleVariant); dispid 16;
    procedure AddBsplineSurface2(Params: OleVariant); dispid 17;
    procedure SetSurfaceFacets(Params: OleVariant); dispid 18;
    procedure SetSurfaceValidateLevel(Level: Integer); dispid 19;
    procedure SurfaceFromGeoSections; dispid 20;
    function SaveWmfFile(const Name: WideString; DrawAxes: WordBool; DrawBackground: WordBool): Smallint; dispid 21;
    procedure Save; dispid 22;
    procedure SaveAs(const Name: WideString); dispid 23;
    procedure InsertDrawing(const Name: WideString; X: Double; Y: Double; Z: Double); dispid 24;
    procedure ListNC; dispid 25;
    procedure OutputNC(const Name: WideString; OutputTo: AcamOutNc; VisibleOnly: WordBool); dispid 26;
    function Create3DPolyline(X: Double; Y: Double; Z: Double): IPolyLine; dispid 27;
    function Create2DGeometry(X: Double; Y: Double): IGeo2D; dispid 28;
    function CreateWorkPlane(X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                             Z2: Double; X3: Double; Y3: Double; Z3: Double): IWorkPlane; dispid 29;
    procedure SetWorkPlane(const Wp: IWorkPlane); dispid 30;
    function GetWorkPlane: IWorkPlane; dispid 31;
    procedure CancelWorkPlane; dispid 32;
    function GetFirstLayer: ILayer; dispid 33;
    function GetLayerCount: Integer; dispid 34;
    function GetLayer: ILayer; dispid 35;
    procedure SetLayer(const Layer: ILayer); dispid 36;
    function CreateLayer(const Name: WideString): ILayer; dispid 37;
    procedure Redraw; dispid 38;
    function UserSelectOneGeo(const Prompt: WideString): IPath; dispid 39;
    function UserSelectMultiGeos(const Prompt: WideString; Flags: Integer): WordBool; dispid 40;
    function CreateEllipse(Width: Double; Height: Double; NumQuads: Smallint; 
                           NumArcsPerQuad: Smallint; CenterX: Double; CenterY: Double): IPath; dispid 41;
    function CreateInvolute(BaseCircleDiameter: Double; NumQuads: Smallint; CenterX: Double; 
                            CenterY: Double): IPath; dispid 42;
    function CreatePolygon(Diameter: Double; NumSides: Integer; InsideCircle: WordBool; 
                           CenterX: Double; CenterY: Double): IPath; dispid 43;
    function Join: IPaths; dispid 44;
    procedure SetGeosSelected(Selected: WordBool); dispid 45;
    procedure DeleteSelected; dispid 46;
    function FindGeoAtPointL(X: Double; Y: Double): IPath; dispid 47;
    function CreateCircle(Diameter: Double; CenterX: Double; CenterY: Double): IPath; dispid 48;
    function CreateCircle2(Diameter: Double; CenterX: Double; CenterY: Double; CW: WordBool; 
                           StartDir: Double): IPath; dispid 49;
    function Create2DLine(X1: Double; Y1: Double; X2: Double; Y2: Double): IPath; dispid 50;
    function CreateText(const Text: WideString; X: Double; Y: Double; Height: Double): IPaths; dispid 51;
    function CreateRectangle(X1: Double; Y1: Double; X2: Double; Y2: Double): IPath; dispid 52;
    function CreateCadGeometry: IGeoCad; dispid 53;
    function CreateNestData(const FileName: WideString): IDispatch; dispid 54;
    function CreateMaterial: IMaterial; dispid 55;
    procedure SetMaterial(const Material: IMaterial); dispid 56;
    function GetMaterial: IMaterial; dispid 57;
    procedure SelectMaterial(const Name: WideString); dispid 58;
    procedure SetXORMode(On_: WordBool); dispid 59;
    procedure MoveTo(X: Double; Y: Double; Z: Double); dispid 60;
    procedure DrawTo(X: Double; Y: Double; Z: Double); dispid 61;
    procedure DrawCrossHairs(X: Double; Y: Double; Z: Double); dispid 62;
    function GetPickPointX: Double; dispid 63;
    function GetPickPointY: Double; dispid 64;
    function GetPickElem: IElement; dispid 65;
    procedure RemoveCrossHairs; dispid 66;
    procedure Clear(Geometry: WordBool; Construction: WordBool; ToolPaths: WordBool; 
                    Dimensions: WordBool; Splines: WordBool; Surfaces: WordBool; 
                    UserLayers: WordBool; Text: WordBool); dispid 67;
    function GetFirstToolPath: IPath; dispid 68;
    function GetLastToolPath: IPath; dispid 69;
    function GetToolPathCount: Integer; dispid 70;
    function GetMaterialGeo(out TopZ: Double; out BottomZ: Double): IPath; dispid 71;
    function SetToolSideAuto(Type_: AcamAutoToolSide): WordBool; dispid 72;
    function UserSelectMultiToolPaths(const Prompt: WideString; Flags: Integer): WordBool; dispid 73;
    procedure SetToolPathsSelected(Selected: WordBool); dispid 74;
    procedure GetExtent(out X1: Double; out Y1: Double; out Z1: Double; out X2: Double; 
                        out Y2: Double; out Z2: Double); dispid 75;
    procedure ZoomToBox(X1: Double; Y1: Double; X2: Double; Y2: Double; MarginPerCent: Double); dispid 76;
    function GetNextGroupNumberForToolPaths: Smallint; dispid 77;
    function GetNextGroupNumberForGeometries: Smallint; dispid 78;
    function UserGet2DPoint(const Prompt: WideString; var X: Double; var Y: Double): AcamUser; dispid 79;
    function UserGet3DPoint(const Prompt: WideString; var X: Double; var Y: Double; var Z: Double): AcamUser; dispid 80;
    function GetAreaOfSelectedToolPaths(HatchColor: AcamColor): Double; dispid 81;
    function GetAreaOfSelectedGeometries(HatchColor: AcamColor): Double; dispid 82;
    property Materials: IMaterials readonly dispid 83;
    function CreatePathCollection: IPaths; dispid 84;
    property Geometries: IPaths readonly dispid 85;
    property ToolPaths: IPaths readonly dispid 86;
    procedure UpdateRapids; dispid 87;
    function UserSelectOneToolPath(const Prompt: WideString): IPath; dispid 88;
    function UserSelectMultiGeosCollection(const Prompt: WideString; Flags: Integer): IPaths; dispid 89;
    property WorkPlanes: IWorkPlanes readonly dispid 90;
    property Layers: ILayers readonly dispid 91;
    property UserAction: AcamUser readonly dispid 92;
    function GetNestInformation: IDispatch; dispid 93;
    property Operations: IOperations readonly dispid 94;
    property Options: IDrawingOptions readonly dispid 95;
    function AutoClose(X: Double; Y: Double; GapTolerance: Double): IPath; dispid 96;
    function CreateTextAlongPath(const Text: WideString; const Path: IPath; 
                                 Justify: AcamJustifyType; Height: Double; CharacterGap: Double): IPaths; dispid 97;
    function CreateFastGeometry: IFastGeometry; dispid 98;
    procedure OrderSelectedGeometries(const FirstPath: IPath); dispid 99;
    function GetSheetDatabase: IDispatch; dispid 100;
    procedure OrderManual(const Ordered: IPaths); dispid 101;
    property Dimension: IDimension readonly dispid 102;
    property Tmat[i: Smallint]: Double readonly dispid 103;
    property Splines: ISplines readonly dispid 104;
    function UserSelectOneSpline(const Prompt: WideString): ISpline; dispid 105;
    function UserSelectMultiSplines(const Prompt: WideString; Flags: Integer): WordBool; dispid 106;
    procedure PrintOut(DrawAxes: WordBool; Mono: WordBool; Orientation: AcamOrient; 
                       Scale: OleVariant); dispid 107;
    property Surfaces: ISurfaces readonly dispid 108;
    function UserSelectOneSurface(const Prompt: WideString): ISurface; dispid 109;
    function UserSelectMultiSurfaces(const Prompt: WideString; Flags: Integer): WordBool; dispid 110;
    property BackgroundColor: AcamColor dispid 111;
    function SaveDxfFile(const Name: WideString; VisibleOnly: WordBool; DecimalPlaces: Smallint): Smallint; dispid 112;
    function SaveIgesFile(const Name: WideString; VisibleOnly: WordBool; Units: AcamUnits): Smallint; dispid 113;
    procedure Init3DPane(out Left: Integer; out Top: Integer; out Right: Integer; 
                         out Bottom: Integer; out Hwnd: Integer); dispid 114;
    property Bold: WordBool writeonly dispid 115;
    property Italic: WordBool writeonly dispid 116;
    property ScreenUpdating: WordBool dispid 117;
    function CreateSurfaceRevolution(X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                                     Z2: Double; StartAngle: Double; EndAngle: Double; 
                                     const CrossSection: IDispatch; Tolerance: Double): ISurface; dispid 118;
    function CreateSurfaceRuled(const StartSection: IDispatch; const EndSection: IDispatch; 
                                Tolerance: Double): ISurface; dispid 119;
    procedure ProjectGeometriesToSurfaces(StepLength: Double; Tolerance: Double; 
                                          Direction: AcamProjectDirection); dispid 120;
    procedure ProjectToolPathsToSurfaces(StepLength: Double; Tolerance: Double; 
                                         Direction: AcamProjectDirection; Axis: AcamAxis; 
                                         ToolAngle: AcamProjectToolAngle; 
                                         ProjectPoint: AcamProjectPoint); dispid 121;
    procedure ProjectGeometriesToWorkPlane(const Wp: IWorkPlane; StepLength: Double; 
                                           Tolerance: Double; Direction: AcamProjectDirection); dispid 122;
    procedure ProjectToolPathsToWorkPlane(const Wp: IWorkPlane; StepLength: Double; 
                                          Tolerance: Double; Direction: AcamProjectDirection; 
                                          Axis: AcamAxis; ToolAngle: AcamProjectToolAngle); dispid 123;
    procedure WrapToolPathsOnToSurfaces(StepLength: Double; Tolerance: Double; Axis: AcamAxis; 
                                        XRef: Double; YRef: Double; ZRef: Double); dispid 124;
    procedure WrapGeometriesOnToSurfaces(StepLength: Double; Tolerance: Double; XRef: Double; 
                                         YRef: Double; ZRef: Double); dispid 125;
    function SaveEmfFile(const Name: WideString; DrawAxes: WordBool; DrawBackground: WordBool): Smallint; dispid 126;
    procedure CreateDefaultMaterialGeo; dispid 127;
    function UserSelectMultiObjects(const Prompt: WideString; Flags: Integer): WordBool; dispid 128;
    function UserSelectOnePath(const Prompt: WideString): IPath; dispid 129;
    function AddBsplineSurface3(Params: OleVariant): ISurface; dispid 130;
    function CreateEllipsePartial(Width: Double; Height: Double; NumQuads: Smallint; 
                                  NumArcsPerQuad: Smallint; CenterX: Double; CenterY: Double; 
                                  StartParam: Double; EndParam: Double): IPath; dispid 131;
    function SectionSTL(StartDistance: Double; Step: Double): ILayers; dispid 132;
    function SectionSurfacesUsingGuideLine(const GuideLine: IPath; Step: Double): IPaths; dispid 133;
    function SectionGeometryUsingWorkPlane(const Wp: IWorkPlane; CircleDiameter: Double): ILayer; dispid 134;
    function UserGet2DPointWithRubberBand(const Prompt: WideString; Type_: AcamRubberBandType; 
                                          X1: Double; Y1: Double; X2: Double; Y2: Double; 
                                          var X: Double; var Y: Double): AcamUser; dispid 135;
    property Attribute[const Index: WideString]: OleVariant dispid 136;
    property Text: ITexts readonly dispid 137;
    function CreateText2(const Text: WideString; X: Double; Y: Double; Height: Double): IText; dispid 138;
    function CreateTextAlongPath2(const Text: WideString; const Path: IPath; 
                                  Justify: AcamJustifyType; Height: Double; CharacterGap: Double): IText; dispid 139;
    function HatchPoint(X: Double; Y: Double; Style: AcamHatchStyle; Angle: Double; 
                        Spacing: Double; SpacePercent: Double; GapTolerance: Double): IPaths; dispid 140;
    function HatchPath(const Path: IPath; Style: AcamHatchStyle; Angle: Double; Spacing: Double; 
                       SpacePercent: Double): IPaths; dispid 141;
    property IsoViewPort[i: Smallint]: Double readonly dispid 142;
    property DrawingColor: AcamColor writeonly dispid 143;
    property DrawingArcTolerance: Double readonly dispid 144;
    function GetAttributeCount: Integer; dispid 145;
    function GetAttributeName(Index: Integer): WideString; dispid 146;
    function UserGet2DPointWithCallBack(const Prompt: WideString; const Function_: WideString; 
                                        var X: Double; var Y: Double): AcamUser; dispid 147;
    property TmatForWindow[Window: AcamWindow; i: Smallint]: Double readonly dispid 148;
    procedure RestrictWindowDrawing(Window: AcamWindow); dispid 149;
    property ActiveWindow: AcamWindow dispid 150;
    property FirstWindow: AcamWindow readonly dispid 151;
    property LastWindow: AcamWindow readonly dispid 152;
    procedure SetSnapMode(Snap: AcamSnap; Sticky: WordBool; MustSnap: WordBool); dispid 153;
    function CreateSurfaceSwept2(const StartSection: IDispatch; const CurveOfSweep: IDispatch; 
                                 Tolerance: Double; RotateSections: WordBool): ISurface; dispid 154;
    function CreateSurfaceSwept3(const StartSection: IDispatch; const CurveOfSweep: IDispatch; 
                                 const FinishSection: IDispatch; Tolerance: Double; 
                                 RotateSections: WordBool): ISurface; dispid 155;
    function CreateSurfaceCoons3(const Edge1: IDispatch; const Edge2: IDispatch; 
                                 const Edge3: IDispatch; Tolerance: Double): ISurface; dispid 156;
    function CreateSurfaceCoons4(const Edge1: IDispatch; const Edge2: IDispatch; 
                                 const Edge3: IDispatch; const Edge4: IDispatch; Tolerance: Double): ISurface; dispid 157;
    function CreateSurfaceFillet(const Surface1: ISurface; const Surface2: ISurface; 
                                 StartX: Double; StartY: Double; StartZ: Double; 
                                 StartRadius: Double; EndRadius: Double; StepLength: Double): ISurface; dispid 158;
    procedure CreateSurfaceTriCornerFillet(const Surface1: ISurface; const Surface2: ISurface; 
                                           const Surface3: ISurface; Start1X: Double; 
                                           Start1Y: Double; Start1Z: Double; Start2X: Double; 
                                           Start2Y: Double; Start2Z: Double; Start3X: Double; 
                                           Start3Y: Double; Start3Z: Double; Radius: Double; 
                                           StepLength: Double); dispid 159;
    property OperationsForTurret[Turret: AcamLatheTurret; Station: AcamLatheStation]: IOperations readonly dispid 160;
    function CreateWorkPlaneDeveloped(const LineElem: IElement): IWorkPlane; dispid 161;
    function CreateWorkPlaneFromZAxis(X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                                      Z2: Double): IWorkPlane; dispid 162;
    property DrawingLineStyle: AcamLineStyle writeonly dispid 163;
    property PickTolerance: Double readonly dispid 164;
    procedure DrawToQuick(X: Double; Y: Double; Z: Double); dispid 165;
    procedure StartDrawToQuick; dispid 166;
    procedure FinishDrawToQuick; dispid 167;
    function UserSelectMultiText(const Prompt: WideString; Flags: Integer): WordBool; dispid 168;
    function UserSelectMultiAddinObjects(const Prompt: WideString; Flags: Integer): WordBool; dispid 169;
    procedure DeleteAttribute(const Index: WideString); dispid 170;
    procedure Undo; dispid 171;
    procedure StartDrawingInDC(Hdc: Integer; XPixelLeft: Integer; YPixelTop: Integer; 
                               XPixelRight: Integer; YPixelBottom: Integer; XUserMin: Double; 
                               YUserMin: Double; XUserMax: Double; YUserMax: Double); dispid 172;
    procedure StopDrawingInDC; dispid 173;
    procedure AddToRecentFileList; dispid 174;
    property Modified: WordBool dispid 175;
    property DrawingColorRGB: OLE_COLOR writeonly dispid 176;
    property BackgroundColorRGB: OLE_COLOR dispid 177;
    function CreateTextCollection: ITexts; dispid 178;
    property OutputNCStatus: Smallint readonly dispid 179;
    property ThreeDViewsDividerX: Smallint dispid 180;
    property ThreeDViewsDividerY: Smallint dispid 181;
    property STLFacets: OleVariant readonly dispid 182;
    property SolidFacets[const SolidName: WideString; Tolerance: Double]: OleVariant readonly dispid 183;
    function UserSelectOneAddinObject(const Prompt: WideString; Flags: Integer): WordBool; dispid 184;
    property SnapMode: AcamSnap readonly dispid 185;
    function UserSelectOneGeoOrSpline(const Prompt: WideString): IDispatch; dispid 186;
    procedure DrawToArc(X: Double; Y: Double; Z: Double; XCenter: Double; YCenter: Double; 
                        CW: WordBool); dispid 187;
    procedure SetXORAnyColorMode(On_: WordBool); dispid 188;
    property HideEditBoxes: WordBool dispid 189;
    property Temp: WordBool readonly dispid 190;
    procedure SetISOViewDirection(X: Double; Y: Double; Z: Double); dispid 191;
    procedure RotateISOViewX(Angle: Double); dispid 192;
    procedure RotateISOViewY(Angle: Double); dispid 193;
    procedure RotateISOViewZ(Angle: Double); dispid 194;
    property DrawSolidAsWireFrame: WordBool dispid 195;
    function UserGet3DPointWithCallBack(const Prompt: WideString; const Function_: WideString; 
                                        var X: Double; var Y: Double; var Z: Double): AcamUser; dispid 196;
    property Id: Integer readonly dispid 197;
    procedure ZoomToElement(const Elem: IElement); dispid 198;
    procedure ZoomToPath(const Path: IPath); dispid 199;
    property EnableSnap: WordBool writeonly dispid 200;
    property ColorRGB[Index: AcamColorIndex]: OLE_COLOR readonly dispid 201;
    procedure SaveObjectForUndo; dispid 202;
    property ViewWindows: IViewWindows readonly dispid 203;
    function UserSelectMultiGeosCollection2(const Prompt: WideString; Flags: Integer): IPaths; dispid 204;
    procedure SaveStlFile(const Name: WideString; Type_: AcamSTLType; Tolerance: Double); dispid 205;
    function CreateSurfaceFlat(const Boundary: IPath): ISurface; dispid 206;
    function CreateSurfaceExtruded(const Section: IPath; ExtrudeDistance: Double): ISurfaces; dispid 207;
    procedure MirrorSelectedInWorkPlane(const WorkPlane: IWorkPlane; KeepOriginal: WordBool); dispid 208;
    procedure RedrawShadedViews; dispid 209;
    procedure Refresh; dispid 210;
    property BackgroundColorShadingRGB: OLE_COLOR dispid 211;
    property AddInWillHandleSnap: WordBool writeonly dispid 212;
    function CreateSurfaceFlat2(const Boundaries: IPaths): ISurface; dispid 213;
    function UserSelectMultiAddinObjects2(const Prompt: WideString; Flags: Integer; 
                                          const AddinFileName: WideString): WordBool; dispid 214;
    property ShowSelection: WordBool writeonly dispid 215;
    property CurrentViewWindow: IViewWindow readonly dispid 216;
    function ProjectGeometriesToSurfaces2(StepLength: Double; Tolerance: Double; 
                                          Direction: AcamProjectDirection): IPaths; dispid 217;
    function UserSelectOneElement(const Prompt: WideString; out Path: IPath): IElement; dispid 218;
    function SurfaceFromGeoSections2(Tolerance: Double): ISurface; dispid 219;
    function GetClosestSurfacePoint(X: Double; Y: Double; Z: Double; out ClosestSurface: ISurface; 
                                    out XP: Double; out YP: Double; out ZP: Double; out S: Double; 
                                    out T: Double): WordBool; dispid 220;
    property STLInterface: IDispatch readonly dispid 221;
    property SolidInterface: IDispatch readonly dispid 222;
    property ParametricInterface: IDispatch readonly dispid 223;
    property Clamps: IClamps readonly dispid 224;
    property SolidParts: ISolidParts readonly dispid 225;
    function GetNextGroupNumberForSurfaces: Smallint; dispid 226;
    property Workpieces: IWorkpieces readonly dispid 227;
    property Workpiece: IWorkpiece readonly dispid 228;
    property App: IAlphaCamApp readonly dispid 229;
    function UserSelectOneClamp(const Prompt: WideString): IClamp; dispid 230;
    procedure SaveAsEx(const Name: WideString; Version: AcamSaveAsVersion); dispid 231;
    procedure ClampsSetInitialPositions; dispid 232;
    function CreateWorkPlaneSubSpindle: IWorkPlane; dispid 233;
    procedure SetSubSpindleShift(ZShift: Double); dispid 234;
    function GetSubSpindleWorkPlane: IWorkPlane; dispid 235;
    function UserSelectMultiGeos2(const Prompt: WideString; Flags: Integer; ExtraFlags: Integer): WordBool; dispid 236;
    function CreateSplineCollection: ISplines; dispid 237;
    property MachineConfiguration: IMachineConfiguration readonly dispid 238;
    property MachineComponents: IMachineComponents readonly dispid 239;
    property SnapData: ISnapData readonly dispid 240;
    property SolidSimulationInterface: IDispatch readonly dispid 241;
    property GeoUtilitiesInterface: IDispatch readonly dispid 242;
    property LatheMachineConfiguration: ILatheMachineConfiguration readonly dispid 243;
    property SimulationType: AcamSimulationType readonly dispid 244;
    property SolidSimulationStatus: AcamSolidSimulationStatus readonly dispid 245;
    function GetNextOpGroupNumber: Integer; dispid 246;
    property R2V: IR2V readonly dispid 247;
    property SuppressUpdateRapids: WordBool dispid 248;
    procedure AutoScale; dispid 249;
    procedure WrapAroundGeometry(const Profile: IPath; StepLength: Double; Tolerance: Double; 
                                 XRef: Double; YRef: Double; ZRef: Double; DeleteOriginal: WordBool); dispid 250;
    function SolidSimulation(ShowTools: WordBool): AcamSolidSimulationResult; dispid 251;
    property SolidSimulationStopOnClash: WordBool dispid 252;
    property SimulationAnimateWPMoves: AcamAnimateWPMoves dispid 253;
    procedure CloseSolidSimulation; dispid 254;
    function UserSelectMultiObjects2(const Prompt: WideString; Flags: Integer; ExtraFlags: Integer): WordBool; dispid 255;
    procedure SaveObjectForUndoEx(const Part: ISolidPart); dispid 256;
    procedure SaveStlBinaryFile(const Name: WideString; Type_: AcamSTLType; Tolerance: Double); dispid 257;
    procedure SetSolidPartAsStock(const Part: ISolidPart; Type_: AcamStockType); dispid 258;
    procedure Redo; dispid 259;
    procedure SaveGeometryObjectForUndo; dispid 260;
    property BackgroundColorShadingTop: OLE_COLOR dispid 261;
    property BackgroundColorShadingBottom: OLE_COLOR dispid 262;
    property BackgroundColorShadingGradient: WordBool dispid 263;
    property BackgroundColorWireTop: OLE_COLOR dispid 264;
    property BackgroundColorWireBottom: OLE_COLOR dispid 265;
    property BackgroundColorWireGradient: WordBool dispid 266;
    function RunQuery(const FileName: WideString): Integer; dispid 267;
    function OrderWorkPlanes(RotateAbout: AcamOrderWPRotateAbout; 
                             FiveAxisControl: AcamOrderWP5AxisControl; CWOrder: WordBool; 
                             CWTilt: WordBool; ReOrderToolpaths: WordBool; 
                             OnlyPlanesWithToolPaths: WordBool; ClearEmptyWorkPlanes: WordBool): Integer; dispid 268;
    procedure OrderToolPathsInNestedSheets; dispid 269;
    procedure MovePart(X: Double; Y: Double; Z: Double); dispid 270;
    procedure RotatePart(Angle: Double; X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                         Z2: Double); dispid 271;
    function CreateAlphacamObjectsCollection: IAlphacamObjects; dispid 272;
    function CreateWorkPlaneBestFitPlane: IWorkPlane; dispid 273;
    procedure SaveExternalFile(const Name: WideString; const Type_: WideString); dispid 274;
    procedure SavePreviewImage(const FileName: WideString; ImageType: AcamPreviewImageType; 
                               Width: Integer; Height: Integer; View: AcamView; Shading: WordBool; 
                               Quality: Integer); dispid 275;
    function UserSelectOneAddinObject2(const Prompt: WideString; Flags: Integer; 
                                       const AddinFileName: WideString): WordBool; dispid 276;
    procedure SaveExternalFileEx(const Name: WideString; const Type_: WideString; 
                                 Filter: AcamSaveFilter); dispid 277;
    property SaveFilter: AcamSaveFilter readonly dispid 278;
    function SaveEmfFileEx(const Name: WideString; DrawAxes: WordBool; DrawBackground: WordBool; 
                           AutoScale: WordBool; X1: Double; Y1: Double; X2: Double; Y2: Double; 
                           MarginPerCent: Double): Smallint; dispid 279;
    function SaveWmfFileEx(const Name: WideString; DrawAxes: WordBool; DrawBackground: WordBool; 
                           AutoScale: WordBool; X1: Double; Y1: Double; X2: Double; Y2: Double; 
                           MarginPerCent: Double): Smallint; dispid 280;
    procedure SetRotationForSelectedSolids(Angle: Double; X1: Double; Y1: Double; Z1: Double; 
                                           X2: Double; Y2: Double; Z2: Double); dispid 281;
    procedure SetShiftForSelectedSolids(X: Double; Y: Double; Z: Double); dispid 282;
    procedure ClearEx(Geometry: WordBool; Construction: WordBool; ToolPaths: WordBool; 
                      Dimensions: WordBool; Splines: WordBool; Surfaces: WordBool; 
                      UserLayers: WordBool; Text: WordBool; Solid: WordBool; STL: WordBool); dispid 283;
    procedure SavePreviewImageEx(const FileName: WideString; ImageType: AcamPreviewImageType; 
                                 Width: Integer; Height: Integer; View: AcamView; 
                                 Shading: WordBool; Quality: Integer; DrawAxes: WordBool); dispid 284;
    function CreateShadedBall(RadiusMM: Double; ColourRGB: OLE_COLOR): IShadedBall; dispid 285;
    property ToolTurrets: IToolTurrets readonly dispid 286;
    property RapidManagerEnable: WordBool readonly dispid 287;
    property RapidManagerSafeRapidLevel: Double readonly dispid 288;
    procedure SetRapidManager(Enable: WordBool; SafeRapidLevel: Double); dispid 289;
    property UserAbortType: AcamUserAbortType dispid 290;
    procedure OutputNCEx(const Name: WideString; OutputTo: AcamOutNc; VisibleOnly: WordBool; 
                         ShowErrors: WordBool); dispid 291;
    property OutputNCExErrorCode: Integer readonly dispid 292;
    property MultiDrillUnit: IMultiDrillUnit readonly dispid 293;
    function OpenMultiDrillUnit(const FileName: WideString): IMultiDrillUnit; dispid 294;
    procedure ExpandOperations; dispid 295;
    procedure CollapseOperations; dispid 296;
    procedure UndoWithNoRedo; dispid 297;
    function CreateSurfaceCollection: ISurfaces; dispid 298;
    procedure Transform2DSelected; dispid 299;
    procedure MoveNestedSheetAndPartsToDrawing(const SheetPath: IPath; const NewDrawing: IDrawing; 
                                               CopyBeforeMove: WordBool); dispid 300;
    property HasPanelingSheets: WordBool readonly dispid 301;
    procedure SimplifySTL(SimplifyPercentage: Double; ToleranceScaleFactor: Double; 
                          KeepOriginal: WordBool); dispid 302;
    property SaveExternalFileExTolerance: Double dispid 303;
    function GetGeosFrom(Index: Integer): IPaths; dispid 304;
    function GetToolPathsFrom(Index: Integer): IPaths; dispid 305;
    function GetSplinesFrom(Index: Integer): ISplines; dispid 306;
    property SimulationStopOnProgramStop: WordBool dispid 307;
    function SaveSolidParts(const OutputDirectory: WideString; const BaseFilename: WideString; 
                            FilenameModifier: AcamSolidPartFilenameModifier; Align: WordBool; 
                            OverwriteExisting: WordBool; out Filenames: WideString): Integer; dispid 308;
    procedure SavePreviewImageNoMargin(const FileName: WideString; ImageType: AcamPreviewImageType; 
                                       Width: Integer; Height: Integer; View: AcamView; 
                                       Shading: WordBool; Quality: Integer; DrawAxes: WordBool); dispid 309;
    function CreateEllipsePartial2(Width: Double; Height: Double; NumQuads: Smallint; 
                                   Tolerance: Double; CenterX: Double; CenterY: Double; 
                                   StartParam: Double; EndParam: Double): IPath; dispid 310;
    function SaveEmfFileEx2(const Name: WideString; DrawAxes: WordBool; DrawBackground: WordBool; 
                            AutoScale: WordBool; X1: Double; Y1: Double; X2: Double; Y2: Double; 
                            MarginPerCent: Double; View: AcamView; Width: Integer; Height: Integer): Smallint; dispid 311;
    function GetUpdatedStockSTL(const STLOutDir: WideString; const StockName: WideString; 
                                RapidResult: WordBool; ComplexityRatio: Double; Tolerance: Double): Integer; dispid 312;
    procedure SetSimulationSpeed(Speed: Single); dispid 313;
    procedure OutputSimulationDiskGuardVectors(const OutFileName: WideString; 
                                               BlockSimulator: WordBool); dispid 314;
    procedure LoadMachine(const FileName: WideString); dispid 315;
    procedure SaveMachine(const FileName: WideString); dispid 316;
    procedure ClearMachine; dispid 317;
    procedure OrderToolPathsInCurrentNestedSheetOrder; dispid 318;
    procedure SkewSelectedGeos(Corner: AcamSkewCorner; TargetX: Double; TargetY: Double); dispid 319;
    procedure SlantSelectedGeos(AngleDegrees: Double); dispid 320;
    function CreatePathsBuilder: IPathsBuilder; dispid 321;
    property SimulationAnimateToolHomeMoves: WordBool dispid 322;
    function CreateEdgesForSawing: IPaths; dispid 323;
    function GetQueryLayerNames(const FileName: WideString): WideString; dispid 324;
    property SimulationToolLib: WideString dispid 325;
    procedure BeforeNCSIMULCommand(NCVerification: AcamNCVerification; Flags: Integer); dispid 326;
    procedure AfterNCSIMULCommand; dispid 327;
    function CheckSimulationCollisions: WordBool; dispid 328;
    procedure GetSimulationWorkOffset(out X: Double; out Y: Double; out Z: Double); dispid 329;
    procedure SetSimulationWorkOffset(newX: Double; newY: Double; newZ: Double); dispid 330;
    function CreateSlot(X: Double; Y: Double; Length: Double; Radius: Double; Angle: Double): IPath; dispid 331;
    function GetWorkPlaneCount: Integer; dispid 332;
    procedure DeleteEmptyWorkPlanesFrom(Index: Integer); dispid 333;
    property RapidManagerSafeRapidRadiusCylinder: Double readonly dispid 334;
    property RapidManagerSafeRapidZ: WordBool readonly dispid 335;
    property RapidManagerSafeRapidCylindrical: WordBool readonly dispid 336;
    procedure GetRapidManagerCylindricalAxis(out X1: Double; out Y1: Double; out Z1: Double; 
                                             out X2: Double; out Y2: Double; out Z2: Double); dispid 337;
    procedure SetRapidManagerZ(Enable: WordBool; SafeRapidLevel: Double; allowPlanar: WordBool); dispid 338;
    procedure SetRapidManagerCylindrical(Enable: WordBool; SafeRapidLevel: Double; 
                                         allowPlanar: WordBool; X1: Double; Y1: Double; Z1: Double; 
                                         X2: Double; Y2: Double; Z2: Double); dispid 339;
    procedure SetRapidManagerSpherical(Enable: WordBool; SafeRapidLevel: Double; 
                                       allowPlanar: WordBool; X1: Double; Y1: Double; Z1: Double); dispid 340;
    property RapidManagerSafeRapidRadiusSphere: Double readonly dispid 341;
    property RapidManagerSafeRapidSpherical: WordBool readonly dispid 342;
    procedure GetRapidManagerSphereCentrePoint(out X1: Double; out Y1: Double; out Z1: Double); dispid 343;
    procedure UpdateToolPaths; dispid 344;
    function CreateMin3DBoundingBox(FacetTolerance: Double; AutoAlign: WordBool): IPath; dispid 345;
    property SolidSimulationInterface2: IDispatch readonly dispid 346;
    function GetPickPointZ: Double; dispid 347;
    property HasSheets: WordBool readonly dispid 348;
    function GetNextGroupNumberForSawCannedCycle: Smallint; dispid 349;
  end;

// *********************************************************************//
// Interface: IPath
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {995E5092-462D-11D2-9869-00104B4AF281}
// *********************************************************************//
  IPath = interface(IDispatch)
    ['{995E5092-462D-11D2-9869-00104B4AF281}']
    function Get_Selected: WordBool; safecall;
    procedure Set_Selected(pVal: WordBool); safecall;
    function Get_ToolSide: AcamToolSide; safecall;
    procedure Set_ToolSide(pVal: AcamToolSide); safecall;
    function Get_Closed: WordBool; safecall;
    function Get_ToolInOut: AcamToolInOut; safecall;
    procedure Set_ToolInOut(pVal: AcamToolInOut); safecall;
    function Get_CW: Smallint; safecall;
    procedure Set_CW(pVal: Smallint); safecall;
    function Get_MaxXL: Double; safecall;
    function Get_MinXL: Double; safecall;
    function Get_MaxYL: Double; safecall;
    function Get_MinYL: Double; safecall;
    function Get_Construction: WordBool; safecall;
    procedure Set_Construction(pVal: WordBool); safecall;
    function Get_Length: Double; safecall;
    function Get_IsDrilling: WordBool; safecall;
    function Get_IsSubroutineCopy: WordBool; safecall;
    function Get_Attribute(const Index: WideString): OleVariant; safecall;
    procedure Set_Attribute(const Index: WideString; pVal: OleVariant); safecall;
    function Get_PathType: AcamPathType; safecall;
    function Get_IsSubroutineOriginal: WordBool; safecall;
    function Get_Sheet: WordBool; safecall;
    procedure Set_Sheet(pVal: WordBool); safecall;
    function Get_Billet: WordBool; safecall;
    procedure Set_Billet(pVal: WordBool); safecall;
    function Get_Visible: WordBool; safecall;
    procedure Set_Visible(pVal: WordBool); safecall;
    function Get_IsWorkVolume: WordBool; safecall;
    function Get_McComp: AcamComp; safecall;
    function Get_SubroutineNumber: Integer; safecall;
    function Get_Group: Smallint; safecall;
    procedure Set_Group(pVal: Smallint); safecall;
    function GetNext: IPath; safecall;
    procedure SetStartPoint(X: Double; Y: Double); safecall;
    function GetLayer: ILayer; safecall;
    function GetWorkPlane: IWorkPlane; safecall;
    function GetFirstElem: IElement; safecall;
    function GetLastElem: IElement; safecall;
    function GetElemCount: Integer; safecall;
    procedure SetWorkPlane(const Wp: IWorkPlane); safecall;
    function GetCircleProperties: ICircleProperties; safecall;
    procedure SetLayer(const Layer: ILayer); safecall;
    function Redraw: Smallint; safecall;
    function Copy: IPath; safecall;
    procedure MoveL(X: Double; Y: Double); safecall;
    procedure MoveG(X: Double; Y: Double; Z: Double); safecall;
    procedure RotateL(Angle: Double; BaseX: Double; BaseY: Double); safecall;
    procedure RotateG(Angle: Double; X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                      Z2: Double); safecall;
    procedure ScaleL(Factor: Double; BaseX: Double; BaseY: Double); safecall;
    procedure ScaleG(Factor: Double; BaseX: Double; BaseY: Double; BaseZ: Double); safecall;
    procedure ScaleL2(FactorX: Double; FactorY: Double; BaseX: Double; BaseY: Double); safecall;
    procedure MirrorL(X1: Double; Y1: Double; X2: Double; Y2: Double); safecall;
    procedure MirrorG(const Wp: IWorkPlane); safecall;
    function BreakAtPoint(X: Double; Y: Double): IPath; safecall;
    function BreakWithCuttingGeos: IPaths; safecall;
    procedure Fillet(Radius: Double); safecall;
    procedure Chamfer(Dist1: Double; Dist2: Double); safecall;
    function Extend(Start: WordBool): WordBool; safecall;
    function Explode: IPaths; safecall;
    function SetWorkVolume(TopZ: Double; BottomZ: Double): WordBool; safecall;
    function SetMaterial(TopZ: Double; BottomZ: Double): WordBool; safecall;
    function Offset(Distance: Double; Side: AcamToolSide): IPaths; safecall;
    function CreateSpline(Tolerance: Double): ISpline; safecall;
    function PointAtDistanceAlongPathL(Distance: Double; out XP: Double; out YP: Double; 
                                       out Element: IElement): WordBool; safecall;
    procedure Reverse; safecall;
    function PointAtDistanceAlongPathG(Distance: Double; out XP: Double; out YP: Double; 
                                       out ZP: Double; out Element: IElement): WordBool; safecall;
    function GetTool: IMillTool; safecall;
    function GetMillData: IMillData; safecall;
    procedure GetDisplacement(out X: Double; out Y: Double); safecall;
    procedure TrimWithCuttingGeos(X: Double; Y: Double); safecall;
    function IntersectWithLine(X1: Double; Y1: Double; X2: Double; Y2: Double; 
                               IncludeTangents: WordBool; out XIntersection: OleVariant; 
                               out YIntersection: OleVariant): Integer; safecall;
    function CopyTemporary: IPath; safecall;
    procedure StoreTemporary; safecall;
    function OffsetTemporary(Distance: Double; Side: AcamToolSide; Corners: AcamCorners): IPaths; safecall;
    function TestInsidePath(const Path2: IPath): AcamResult; safecall;
    function TestIntersectPath(const Path2: IPath; XShift2: Double; YShift2: Double): WordBool; safecall;
    function IsPointInside(X: Double; Y: Double): WordBool; safecall;
    function PrepareNestToolPath: WordBool; safecall;
    procedure ResetCloneFlags; safecall;
    procedure AddPath(const Path2: IPath); safecall;
    function IsSame(const Path2: IPath): WordBool; safecall;
    function Get_IsPathAllRapids: WordBool; safecall;
    function IsInWindow: WordBool; safecall;
    function CopyAsSubroutine(XDisplacement: Double; YDisplacement: Double; Group: Smallint): IPath; safecall;
    procedure RemoveNegativeOverlap; safecall;
    function Get_HasLoops: WordBool; safecall;
    procedure SetIgnoreFoul(Val: WordBool); safecall;
    function RemoveLoops(MakeLoopPath: WordBool): IPaths; safecall;
    function DragMove(const Prompt: WideString; XBase: Double; YBase: Double; Flags: Integer; 
                      const Events: IDragEvents; out XNew: Double; out YNew: Double): Integer; safecall;
    procedure DeleteRapids(Leading: WordBool; Trailing: WordBool); safecall;
    procedure GetSheetArea(HatchColor: AcamColor; out SheetArea: Double; out ScrapArea: Double); safecall;
    function GetArea(HatchColor: AcamColor): Double; safecall;
    function CopyTemporaryAsSubroutine(XDisplacement: Double; YDisplacement: Double; Group: Smallint): IPath; safecall;
    function Get_ZSubroutines: WordBool; safecall;
    procedure Set_ZSubroutines(pVal: WordBool); safecall;
    function GetRectangleProperties: IRectangleProperties; safecall;
    function GetFeedExtent(out MinX: Double; out MinY: Double; out MaxX: Double; out MaxY: Double): WordBool; safecall;
    function Get_Dimension: WordBool; safecall;
    procedure Set_Dimension(pVal: WordBool); safecall;
    function Get_Elements: IElements; safecall;
    procedure SetTool(const Tool: IMillTool); safecall;
    procedure SetMillData(const MD: IMillData); safecall;
    procedure SetLeadInOutAuto(LeadIn: AcamLeadType; LeadOut: AcamLeadType; 
                               LengthMultiplier: Double; RadiusMultiplier: Double; Angle: Double; 
                               SlopeIn: WordBool; SlopeOut: WordBool; Overlap: Double); safecall;
    procedure Bridge(const Path2: IPath; X1: Double; Y1: Double; X2: Double; Y2: Double; 
                     BridgeWidth: Double); safecall;
    function GetLaserData: ILaserData; safecall;
    function Get_OpNo: Smallint; safecall;
    procedure Set_OpNo(pVal: Smallint); safecall;
    function GetAttributeCount: Integer; safecall;
    function GetAttributeName(Index: Integer): WideString; safecall;
    procedure GetClosestPointL(XTest: Double; YTest: Double; out XClose: Double; 
                               out YClose: Double; out Element: IElement); safecall;
    function Get_LineType: AcamLineType; safecall;
    procedure Set_LineType(pVal: AcamLineType); safecall;
    procedure FitArcs(ChordTolerance: Double; MaximumRadius: Double); safecall;
    procedure SlowDownForCorners(DecelerationDistance: Double; NumberOfSteps: Integer; 
                                 PercentOfFullSpeed: Double; MaxRadius: Double; MaxAngle: Double; 
                                 AccelerateOut: WordBool); safecall;
    procedure SetLeadInOutManual(LeadIn: AcamLeadType; LeadOut: AcamLeadType; SlopeIn: WordBool; 
                                 SlopeOut: WordBool; XIn: Double; YIn: Double; XOut: Double; 
                                 YOut: Double; Overlap: OleVariant; RadiusMultiplier: OleVariant); safecall;
    procedure AddSupportTag(TagTopZ: Single; TagLength: Single; Type_: AcamTagType; X: Double; 
                            Y: Double); safecall;
    procedure RemoveTag; safecall;
    procedure AddDirectInput(Location: AcamDirectInputLocation; const NCCode: WideString; 
                             Element: OleVariant); safecall;
    procedure AddPathToStart(const Path2: IPath); safecall;
    function Get_Color: AcamColor; safecall;
    procedure Set_Color(pVal: AcamColor); safecall;
    function Get_IsTag: WordBool; safecall;
    function Get_IsToolPath: WordBool; safecall;
    function Get_NoRapidUpBefore: WordBool; safecall;
    procedure Set_NoRapidUpBefore(pVal: WordBool); safecall;
    procedure Erase; safecall;
    procedure FitLines(ChordTolerance: Double); safecall;
    procedure FitLinesAndArcs(ChordTolerance: Double; MaximumRadius: Double); safecall;
    function CreateLatheBelowCLPath: IPath; safecall;
    function Get_LathePart: WordBool; safecall;
    procedure Set_LathePart(pVal: WordBool); safecall;
    procedure SetLaserData(const LD: ILaserData); safecall;
    function Get_Is3D: WordBool; safecall;
    function Get_CompOnRapid: WordBool; safecall;
    procedure Set_CompOnRapid(pVal: WordBool); safecall;
    function Get_Disabled: WordBool; safecall;
    procedure Set_Disabled(pVal: WordBool); safecall;
    procedure DeleteAttribute(const Index: WideString); safecall;
    function Get_STL: WordBool; safecall;
    procedure Set_STL(pVal: WordBool); safecall;
    procedure MoveToDrawing(const NewDrawing: IDrawing); safecall;
    function Get_Name: WideString; safecall;
    procedure Set_Name(const pVal: WideString); safecall;
    function Get_IsDrillSub: WordBool; safecall;
    function Get_ColorRGB: OLE_COLOR; safecall;
    procedure Set_ColorRGB(pVal: OLE_COLOR); safecall;
    function Get_SyncStart: Smallint; safecall;
    procedure Set_SyncStart(pVal: Smallint); safecall;
    function Get_SyncEnd: Smallint; safecall;
    procedure Set_SyncEnd(pVal: Smallint); safecall;
    procedure EliminatePoints(ChordTolerance: Double); safecall;
    procedure Set3DApproach(Method: Acam3DApproachMethod; Slope: Acam3DApproachSlope; 
                            ApproachAngle: Double; ApproachPitch: Double; 
                            HoleDiaMultiplier: Double; ZigZagLength: Double; CW: WordBool); safecall;
    function SetPanel(TopZ: Double; BottomZ: Double): WordBool; safecall;
    procedure ReplaceElements(const Path2: IPath); safecall;
    procedure SaveForUndo; safecall;
    function GetWireData: IWireData; safecall;
    function Get_Temp: WordBool; safecall;
    function OffsetSimple(Distance: Double; Side: AcamToolSide): IPath; safecall;
    function Get_Drawing: IDrawing; safecall;
    procedure Set_IsSubroutineOriginal(pVal: WordBool); safecall;
    procedure Set3DLeadInOutAuto(LeadIn: AcamLeadType; RadiusIn: Double; LengthIn: Double; 
                                 ArcAngleIn: Double; SlopeIn: WordBool; ZSlopeInAmount: Double; 
                                 LeadInSide: AcamToolSide; XIn: Double; YIn: Double; ZIn: Double; 
                                 LeadOut: AcamLeadType; RadiusOut: Double; LengthOut: Double; 
                                 ArcAngleOut: Double; SlopeOut: WordBool; ZSlopeOutAmount: Double; 
                                 LeadOutSide: AcamToolSide; XOut: Double; YOut: Double; 
                                 ZOut: Double; Overlap: Double; ChordTolerance: Double); safecall;
    procedure ShowGhostTool(Show: WordBool); safecall;
    procedure FilletBubble(Radius: Double); safecall;
    function Get_LatheOtherSide: WordBool; safecall;
    function GetTurnData: ITurnData; safecall;
    procedure Delete; safecall;
    function MatchGeometry(const Path2: IPath; out Angle: Double; out X: Double; out Y: Double): WordBool; safecall;
    procedure ProjectGeometryToParallelWorkPlane(const Wp: IWorkPlane); safecall;
    function GetSawNestPath: IPath; safecall;
    procedure SaveForUndoAdded; safecall;
    function GetFeedExtentXYG(out MinX: Double; out MinY: Double; out MaxX: Double; out MaxY: Double): WordBool; safecall;
    function GetSawPlacePath: IPath; safecall;
    procedure Set3DLeadInOutAutoEx(LeadIn: AcamLeadType; RadiusIn: Double; LengthIn: Double; 
                                   ArcAngleIn: Double; SlopeIn: WordBool; ZSlopeInAmount: Double; 
                                   LeadInSide: AcamToolSide; XIn: Double; YIn: Double; ZIn: Double; 
                                   LeadOut: AcamLeadType; RadiusOut: Double; LengthOut: Double; 
                                   ArcAngleOut: Double; SlopeOut: WordBool; 
                                   ZSlopeOutAmount: Double; LeadOutSide: AcamToolSide; 
                                   XOut: Double; YOut: Double; ZOut: Double; Overlap: Double; 
                                   ChordTolerance: Double; FeedDownDistance: Double); safecall;
    function CopyPartial(X1: Double; Y1: Double; X2: Double; Y2: Double): IPath; safecall;
    procedure Set_Temp(pVal: WordBool); safecall;
    function Get_DontInvalidate: WordBool; safecall;
    procedure Set_DontInvalidate(pVal: WordBool); safecall;
    function GetBitmap: IGeoBitmap; safecall;
    function BreakAtElement(const Element: IElement): IPath; safecall;
    function Get_PreviousSelected: WordBool; safecall;
    function Get_FlagForEditableOp: Integer; safecall;
    procedure Set_FlagForEditableOp(pVal: Integer); safecall;
    procedure ProjectToolPathToParallelWorkPlane(const Wp: IWorkPlane); safecall;
    function TestInsidePathEx(const Path2: IPath): AcamResult; safecall;
    function ConvertToLines(Tolerance: Double): IPath; safecall;
    function Get_Is5Axis: WordBool; safecall;
    procedure SetLeadInOutManualMultiple(LeadIn: AcamLeadType; LeadOut: AcamLeadType; 
                                         const LeadInLines: IPath; const LeadOutLines: IPath; 
                                         ApplyCompOnFirstLine: WordBool; 
                                         RemoveCompOnLastLine: WordBool; Overlap: OleVariant; 
                                         RadiusMultiplier: OleVariant); safecall;
    function CanBeJoinedToOther(const Path2: IPath): WordBool; safecall;
    function ComparesLessForJoin(const Path2: IPath): WordBool; safecall;
    procedure RemoveLeadIn(out pVal: IPath); safecall;
    procedure RemoveLeadOut(out pVal: IPath); safecall;
    function ConvertTo2D(dTolerance: Double): WordBool; safecall;
    function SetMaterialWithType(TopZ: Double; BottomZ: Double; MaterialType: AcamStockType): WordBool; safecall;
    function SetMaterialWithTypeAndSpindle(TopZ: Double; BottomZ: Double; 
                                           MaterialType: AcamStockType; SpindleType: AcamSpindleType): WordBool; safecall;
    procedure CreateFastGeometryData(DiscardTurns: WordBool); safecall;
    procedure QuadrantLimit; safecall;
    function OffsetSpiral(StartDistance: Double; EndDistance: Double; Side: AcamToolSide): IPaths; safecall;
    function GetInsideOrIntersecting(const PathsToCheck: IPaths; Flags: Integer): IPaths; safecall;
    function SimplifyLineSegments(Tolerance: Double; MaintainArcTangency: WordBool): IPath; safecall;
    function Get_TimeForToolPath: Double; safecall;
    function Get_FeedDistanceForToolPath: Double; safecall;
    function Get_SpeedType: AcamLatheSpeed; safecall;
    procedure Set_SpeedType(pVal: AcamLatheSpeed); safecall;
    function Get_FeedType: AcamLatheFeed; safecall;
    procedure Set_FeedType(pVal: AcamLatheFeed); safecall;
    function ValidElementPointForMCComp(X: Double; Y: Double; const Element: IElement; 
                                        ToolDiameter: Double): WordBool; safecall;
    function OffsetTemporaryWithoutSrcCheck(Distance: Double; Side: AcamToolSide; 
                                            Corners: AcamCorners): IPaths; safecall;
    function Get_ClosedEx: WordBool; safecall;
    procedure SetBitmap(const FileName: WideString; IsTemporary: WordBool); safecall;
    procedure ReverseFillet(Radius: Double); safecall;
    function RemoveSmallElements(Length: Double): WordBool; safecall;
    function Get_LineWidthCustom: Double; safecall;
    procedure Set_LineWidthCustom(pVal: Double); safecall;
    procedure Skew(Corner: AcamSkewCorner; TargetX: Double; TargetY: Double; MinX: Double; 
                   MinY: Double; MaxX: Double; MaxY: Double); safecall;
    procedure SetDashAndGapLengths(DashLength: Double; GapLength: Double); safecall;
    procedure GetDashAndGapLengths(out DashLength: Double; out GapLength: Double); safecall;
    function PrepareNestToolPath2: WordBool; safecall;
    function ValidElementPointForMCCompEx(X: Double; Y: Double; const Element: IElement; 
                                          ToolDiameter: Double): AcamMCCompStartPoint; safecall;
    function Get_SawCannedCycle: WordBool; safecall;
    procedure CopySawCannedCycle(NewGroup: Smallint; XShift: Double; YShift: Double; Angle: Double; 
                                 Mirror: WordBool); safecall;
    function GetSawNestPath2(MaterialTop: Double): IPath; safecall;
    procedure ReverseSawToolPath; safecall;
    function Get_Is5AxisHelical: WordBool; safecall;
    procedure TBoneFillet(Radius: Double; XDir: Double; YDir: Double); safecall;
    procedure SetLeadData(const LeadData: ILeadData); safecall;
    function Get_ProcessType: AcamProcessType; safecall;
    procedure ExtendSawToolPathByDistance(X: Double; Y: Double; Z: Double; Distance: Double; 
                                          allCutLevels: WordBool); safecall;
    procedure ExtendSawToolPathToBoundary(X: Double; Y: Double; Z: Double; overExtention: Double; 
                                          allCutLevels: WordBool); safecall;
    procedure ExtendSawToolPathToPoint(X: Double; Y: Double; Z: Double; allCutLevels: WordBool); safecall;
    property Selected: WordBool read Get_Selected write Set_Selected;
    property ToolSide: AcamToolSide read Get_ToolSide write Set_ToolSide;
    property Closed: WordBool read Get_Closed;
    property ToolInOut: AcamToolInOut read Get_ToolInOut write Set_ToolInOut;
    property CW: Smallint read Get_CW write Set_CW;
    property MaxXL: Double read Get_MaxXL;
    property MinXL: Double read Get_MinXL;
    property MaxYL: Double read Get_MaxYL;
    property MinYL: Double read Get_MinYL;
    property Construction: WordBool read Get_Construction write Set_Construction;
    property Length: Double read Get_Length;
    property IsDrilling: WordBool read Get_IsDrilling;
    property IsSubroutineCopy: WordBool read Get_IsSubroutineCopy;
    property Attribute[const Index: WideString]: OleVariant read Get_Attribute write Set_Attribute;
    property PathType: AcamPathType read Get_PathType;
    property IsSubroutineOriginal: WordBool read Get_IsSubroutineOriginal write Set_IsSubroutineOriginal;
    property Sheet: WordBool read Get_Sheet write Set_Sheet;
    property Billet: WordBool read Get_Billet write Set_Billet;
    property Visible: WordBool read Get_Visible write Set_Visible;
    property IsWorkVolume: WordBool read Get_IsWorkVolume;
    property McComp: AcamComp read Get_McComp;
    property SubroutineNumber: Integer read Get_SubroutineNumber;
    property Group: Smallint read Get_Group write Set_Group;
    property IsPathAllRapids: WordBool read Get_IsPathAllRapids;
    property HasLoops: WordBool read Get_HasLoops;
    property ZSubroutines: WordBool read Get_ZSubroutines write Set_ZSubroutines;
    property Dimension: WordBool read Get_Dimension write Set_Dimension;
    property Elements: IElements read Get_Elements;
    property OpNo: Smallint read Get_OpNo write Set_OpNo;
    property LineType: AcamLineType read Get_LineType write Set_LineType;
    property Color: AcamColor read Get_Color write Set_Color;
    property IsTag: WordBool read Get_IsTag;
    property IsToolPath: WordBool read Get_IsToolPath;
    property NoRapidUpBefore: WordBool read Get_NoRapidUpBefore write Set_NoRapidUpBefore;
    property LathePart: WordBool read Get_LathePart write Set_LathePart;
    property Is3D: WordBool read Get_Is3D;
    property CompOnRapid: WordBool read Get_CompOnRapid write Set_CompOnRapid;
    property Disabled: WordBool read Get_Disabled write Set_Disabled;
    property STL: WordBool read Get_STL write Set_STL;
    property Name: WideString read Get_Name write Set_Name;
    property IsDrillSub: WordBool read Get_IsDrillSub;
    property ColorRGB: OLE_COLOR read Get_ColorRGB write Set_ColorRGB;
    property SyncStart: Smallint read Get_SyncStart write Set_SyncStart;
    property SyncEnd: Smallint read Get_SyncEnd write Set_SyncEnd;
    property Temp: WordBool read Get_Temp write Set_Temp;
    property Drawing: IDrawing read Get_Drawing;
    property LatheOtherSide: WordBool read Get_LatheOtherSide;
    property DontInvalidate: WordBool read Get_DontInvalidate write Set_DontInvalidate;
    property PreviousSelected: WordBool read Get_PreviousSelected;
    property FlagForEditableOp: Integer read Get_FlagForEditableOp write Set_FlagForEditableOp;
    property Is5Axis: WordBool read Get_Is5Axis;
    property TimeForToolPath: Double read Get_TimeForToolPath;
    property FeedDistanceForToolPath: Double read Get_FeedDistanceForToolPath;
    property SpeedType: AcamLatheSpeed read Get_SpeedType write Set_SpeedType;
    property FeedType: AcamLatheFeed read Get_FeedType write Set_FeedType;
    property ClosedEx: WordBool read Get_ClosedEx;
    property LineWidthCustom: Double read Get_LineWidthCustom write Set_LineWidthCustom;
    property SawCannedCycle: WordBool read Get_SawCannedCycle;
    property Is5AxisHelical: WordBool read Get_Is5AxisHelical;
    property ProcessType: AcamProcessType read Get_ProcessType;
  end;

// *********************************************************************//
// DispIntf:  IPathDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {995E5092-462D-11D2-9869-00104B4AF281}
// *********************************************************************//
  IPathDisp = dispinterface
    ['{995E5092-462D-11D2-9869-00104B4AF281}']
    property Selected: WordBool dispid 1;
    property ToolSide: AcamToolSide dispid 2;
    property Closed: WordBool readonly dispid 3;
    property ToolInOut: AcamToolInOut dispid 4;
    property CW: Smallint dispid 5;
    property MaxXL: Double readonly dispid 6;
    property MinXL: Double readonly dispid 7;
    property MaxYL: Double readonly dispid 8;
    property MinYL: Double readonly dispid 9;
    property Construction: WordBool dispid 10;
    property Length: Double readonly dispid 1000;
    property IsDrilling: WordBool readonly dispid 1001;
    property IsSubroutineCopy: WordBool readonly dispid 1002;
    property Attribute[const Index: WideString]: OleVariant dispid 1003;
    property PathType: AcamPathType readonly dispid 1004;
    property IsSubroutineOriginal: WordBool dispid 1005;
    property Sheet: WordBool dispid 1006;
    property Billet: WordBool dispid 1007;
    property Visible: WordBool dispid 1008;
    property IsWorkVolume: WordBool readonly dispid 1009;
    property McComp: AcamComp readonly dispid 1010;
    property SubroutineNumber: Integer readonly dispid 1011;
    property Group: Smallint dispid 1012;
    function GetNext: IPath; dispid 11;
    procedure SetStartPoint(X: Double; Y: Double); dispid 12;
    function GetLayer: ILayer; dispid 13;
    function GetWorkPlane: IWorkPlane; dispid 14;
    function GetFirstElem: IElement; dispid 15;
    function GetLastElem: IElement; dispid 16;
    function GetElemCount: Integer; dispid 17;
    procedure SetWorkPlane(const Wp: IWorkPlane); dispid 18;
    function GetCircleProperties: ICircleProperties; dispid 19;
    procedure SetLayer(const Layer: ILayer); dispid 20;
    function Redraw: Smallint; dispid 21;
    function Copy: IPath; dispid 22;
    procedure MoveL(X: Double; Y: Double); dispid 23;
    procedure MoveG(X: Double; Y: Double; Z: Double); dispid 24;
    procedure RotateL(Angle: Double; BaseX: Double; BaseY: Double); dispid 25;
    procedure RotateG(Angle: Double; X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                      Z2: Double); dispid 26;
    procedure ScaleL(Factor: Double; BaseX: Double; BaseY: Double); dispid 27;
    procedure ScaleG(Factor: Double; BaseX: Double; BaseY: Double; BaseZ: Double); dispid 28;
    procedure ScaleL2(FactorX: Double; FactorY: Double; BaseX: Double; BaseY: Double); dispid 29;
    procedure MirrorL(X1: Double; Y1: Double; X2: Double; Y2: Double); dispid 30;
    procedure MirrorG(const Wp: IWorkPlane); dispid 31;
    function BreakAtPoint(X: Double; Y: Double): IPath; dispid 32;
    function BreakWithCuttingGeos: IPaths; dispid 33;
    procedure Fillet(Radius: Double); dispid 34;
    procedure Chamfer(Dist1: Double; Dist2: Double); dispid 35;
    function Extend(Start: WordBool): WordBool; dispid 36;
    function Explode: IPaths; dispid 37;
    function SetWorkVolume(TopZ: Double; BottomZ: Double): WordBool; dispid 38;
    function SetMaterial(TopZ: Double; BottomZ: Double): WordBool; dispid 39;
    function Offset(Distance: Double; Side: AcamToolSide): IPaths; dispid 40;
    function CreateSpline(Tolerance: Double): ISpline; dispid 41;
    function PointAtDistanceAlongPathL(Distance: Double; out XP: Double; out YP: Double; 
                                       out Element: IElement): WordBool; dispid 42;
    procedure Reverse; dispid 43;
    function PointAtDistanceAlongPathG(Distance: Double; out XP: Double; out YP: Double; 
                                       out ZP: Double; out Element: IElement): WordBool; dispid 44;
    function GetTool: IMillTool; dispid 45;
    function GetMillData: IMillData; dispid 46;
    procedure GetDisplacement(out X: Double; out Y: Double); dispid 47;
    procedure TrimWithCuttingGeos(X: Double; Y: Double); dispid 48;
    function IntersectWithLine(X1: Double; Y1: Double; X2: Double; Y2: Double; 
                               IncludeTangents: WordBool; out XIntersection: OleVariant; 
                               out YIntersection: OleVariant): Integer; dispid 49;
    function CopyTemporary: IPath; dispid 50;
    procedure StoreTemporary; dispid 51;
    function OffsetTemporary(Distance: Double; Side: AcamToolSide; Corners: AcamCorners): IPaths; dispid 52;
    function TestInsidePath(const Path2: IPath): AcamResult; dispid 53;
    function TestIntersectPath(const Path2: IPath; XShift2: Double; YShift2: Double): WordBool; dispid 54;
    function IsPointInside(X: Double; Y: Double): WordBool; dispid 55;
    function PrepareNestToolPath: WordBool; dispid 56;
    procedure ResetCloneFlags; dispid 57;
    procedure AddPath(const Path2: IPath); dispid 58;
    function IsSame(const Path2: IPath): WordBool; dispid 59;
    property IsPathAllRapids: WordBool readonly dispid 60;
    function IsInWindow: WordBool; dispid 61;
    function CopyAsSubroutine(XDisplacement: Double; YDisplacement: Double; Group: Smallint): IPath; dispid 62;
    procedure RemoveNegativeOverlap; dispid 63;
    property HasLoops: WordBool readonly dispid 64;
    procedure SetIgnoreFoul(Val: WordBool); dispid 65;
    function RemoveLoops(MakeLoopPath: WordBool): IPaths; dispid 66;
    function DragMove(const Prompt: WideString; XBase: Double; YBase: Double; Flags: Integer; 
                      const Events: IDragEvents; out XNew: Double; out YNew: Double): Integer; dispid 67;
    procedure DeleteRapids(Leading: WordBool; Trailing: WordBool); dispid 68;
    procedure GetSheetArea(HatchColor: AcamColor; out SheetArea: Double; out ScrapArea: Double); dispid 69;
    function GetArea(HatchColor: AcamColor): Double; dispid 70;
    function CopyTemporaryAsSubroutine(XDisplacement: Double; YDisplacement: Double; Group: Smallint): IPath; dispid 71;
    property ZSubroutines: WordBool dispid 72;
    function GetRectangleProperties: IRectangleProperties; dispid 73;
    function GetFeedExtent(out MinX: Double; out MinY: Double; out MaxX: Double; out MaxY: Double): WordBool; dispid 74;
    property Dimension: WordBool dispid 1013;
    property Elements: IElements readonly dispid 1014;
    procedure SetTool(const Tool: IMillTool); dispid 75;
    procedure SetMillData(const MD: IMillData); dispid 76;
    procedure SetLeadInOutAuto(LeadIn: AcamLeadType; LeadOut: AcamLeadType; 
                               LengthMultiplier: Double; RadiusMultiplier: Double; Angle: Double; 
                               SlopeIn: WordBool; SlopeOut: WordBool; Overlap: Double); dispid 77;
    procedure Bridge(const Path2: IPath; X1: Double; Y1: Double; X2: Double; Y2: Double; 
                     BridgeWidth: Double); dispid 78;
    function GetLaserData: ILaserData; dispid 79;
    property OpNo: Smallint dispid 80;
    function GetAttributeCount: Integer; dispid 81;
    function GetAttributeName(Index: Integer): WideString; dispid 82;
    procedure GetClosestPointL(XTest: Double; YTest: Double; out XClose: Double; 
                               out YClose: Double; out Element: IElement); dispid 83;
    property LineType: AcamLineType dispid 84;
    procedure FitArcs(ChordTolerance: Double; MaximumRadius: Double); dispid 85;
    procedure SlowDownForCorners(DecelerationDistance: Double; NumberOfSteps: Integer; 
                                 PercentOfFullSpeed: Double; MaxRadius: Double; MaxAngle: Double; 
                                 AccelerateOut: WordBool); dispid 86;
    procedure SetLeadInOutManual(LeadIn: AcamLeadType; LeadOut: AcamLeadType; SlopeIn: WordBool; 
                                 SlopeOut: WordBool; XIn: Double; YIn: Double; XOut: Double; 
                                 YOut: Double; Overlap: OleVariant; RadiusMultiplier: OleVariant); dispid 87;
    procedure AddSupportTag(TagTopZ: Single; TagLength: Single; Type_: AcamTagType; X: Double; 
                            Y: Double); dispid 88;
    procedure RemoveTag; dispid 89;
    procedure AddDirectInput(Location: AcamDirectInputLocation; const NCCode: WideString; 
                             Element: OleVariant); dispid 90;
    procedure AddPathToStart(const Path2: IPath); dispid 91;
    property Color: AcamColor dispid 92;
    property IsTag: WordBool readonly dispid 93;
    property IsToolPath: WordBool readonly dispid 94;
    property NoRapidUpBefore: WordBool dispid 95;
    procedure Erase; dispid 96;
    procedure FitLines(ChordTolerance: Double); dispid 97;
    procedure FitLinesAndArcs(ChordTolerance: Double; MaximumRadius: Double); dispid 98;
    function CreateLatheBelowCLPath: IPath; dispid 99;
    property LathePart: WordBool dispid 100;
    procedure SetLaserData(const LD: ILaserData); dispid 101;
    property Is3D: WordBool readonly dispid 102;
    property CompOnRapid: WordBool dispid 103;
    property Disabled: WordBool dispid 104;
    procedure DeleteAttribute(const Index: WideString); dispid 105;
    property STL: WordBool dispid 106;
    procedure MoveToDrawing(const NewDrawing: IDrawing); dispid 107;
    property Name: WideString dispid 108;
    property IsDrillSub: WordBool readonly dispid 109;
    property ColorRGB: OLE_COLOR dispid 110;
    property SyncStart: Smallint dispid 111;
    property SyncEnd: Smallint dispid 112;
    procedure EliminatePoints(ChordTolerance: Double); dispid 113;
    procedure Set3DApproach(Method: Acam3DApproachMethod; Slope: Acam3DApproachSlope; 
                            ApproachAngle: Double; ApproachPitch: Double; 
                            HoleDiaMultiplier: Double; ZigZagLength: Double; CW: WordBool); dispid 114;
    function SetPanel(TopZ: Double; BottomZ: Double): WordBool; dispid 115;
    procedure ReplaceElements(const Path2: IPath); dispid 116;
    procedure SaveForUndo; dispid 117;
    function GetWireData: IWireData; dispid 118;
    property Temp: WordBool dispid 119;
    function OffsetSimple(Distance: Double; Side: AcamToolSide): IPath; dispid 120;
    property Drawing: IDrawing readonly dispid 121;
    procedure Set3DLeadInOutAuto(LeadIn: AcamLeadType; RadiusIn: Double; LengthIn: Double; 
                                 ArcAngleIn: Double; SlopeIn: WordBool; ZSlopeInAmount: Double; 
                                 LeadInSide: AcamToolSide; XIn: Double; YIn: Double; ZIn: Double; 
                                 LeadOut: AcamLeadType; RadiusOut: Double; LengthOut: Double; 
                                 ArcAngleOut: Double; SlopeOut: WordBool; ZSlopeOutAmount: Double; 
                                 LeadOutSide: AcamToolSide; XOut: Double; YOut: Double; 
                                 ZOut: Double; Overlap: Double; ChordTolerance: Double); dispid 122;
    procedure ShowGhostTool(Show: WordBool); dispid 123;
    procedure FilletBubble(Radius: Double); dispid 124;
    property LatheOtherSide: WordBool readonly dispid 125;
    function GetTurnData: ITurnData; dispid 126;
    procedure Delete; dispid 127;
    function MatchGeometry(const Path2: IPath; out Angle: Double; out X: Double; out Y: Double): WordBool; dispid 128;
    procedure ProjectGeometryToParallelWorkPlane(const Wp: IWorkPlane); dispid 129;
    function GetSawNestPath: IPath; dispid 130;
    procedure SaveForUndoAdded; dispid 131;
    function GetFeedExtentXYG(out MinX: Double; out MinY: Double; out MaxX: Double; out MaxY: Double): WordBool; dispid 132;
    function GetSawPlacePath: IPath; dispid 133;
    procedure Set3DLeadInOutAutoEx(LeadIn: AcamLeadType; RadiusIn: Double; LengthIn: Double; 
                                   ArcAngleIn: Double; SlopeIn: WordBool; ZSlopeInAmount: Double; 
                                   LeadInSide: AcamToolSide; XIn: Double; YIn: Double; ZIn: Double; 
                                   LeadOut: AcamLeadType; RadiusOut: Double; LengthOut: Double; 
                                   ArcAngleOut: Double; SlopeOut: WordBool; 
                                   ZSlopeOutAmount: Double; LeadOutSide: AcamToolSide; 
                                   XOut: Double; YOut: Double; ZOut: Double; Overlap: Double; 
                                   ChordTolerance: Double; FeedDownDistance: Double); dispid 134;
    function CopyPartial(X1: Double; Y1: Double; X2: Double; Y2: Double): IPath; dispid 135;
    property DontInvalidate: WordBool dispid 136;
    function GetBitmap: IGeoBitmap; dispid 137;
    function BreakAtElement(const Element: IElement): IPath; dispid 138;
    property PreviousSelected: WordBool readonly dispid 139;
    property FlagForEditableOp: Integer dispid 140;
    procedure ProjectToolPathToParallelWorkPlane(const Wp: IWorkPlane); dispid 141;
    function TestInsidePathEx(const Path2: IPath): AcamResult; dispid 142;
    function ConvertToLines(Tolerance: Double): IPath; dispid 143;
    property Is5Axis: WordBool readonly dispid 144;
    procedure SetLeadInOutManualMultiple(LeadIn: AcamLeadType; LeadOut: AcamLeadType; 
                                         const LeadInLines: IPath; const LeadOutLines: IPath; 
                                         ApplyCompOnFirstLine: WordBool; 
                                         RemoveCompOnLastLine: WordBool; Overlap: OleVariant; 
                                         RadiusMultiplier: OleVariant); dispid 145;
    function CanBeJoinedToOther(const Path2: IPath): WordBool; dispid 146;
    function ComparesLessForJoin(const Path2: IPath): WordBool; dispid 147;
    procedure RemoveLeadIn(out pVal: IPath); dispid 148;
    procedure RemoveLeadOut(out pVal: IPath); dispid 149;
    function ConvertTo2D(dTolerance: Double): WordBool; dispid 150;
    function SetMaterialWithType(TopZ: Double; BottomZ: Double; MaterialType: AcamStockType): WordBool; dispid 151;
    function SetMaterialWithTypeAndSpindle(TopZ: Double; BottomZ: Double; 
                                           MaterialType: AcamStockType; SpindleType: AcamSpindleType): WordBool; dispid 152;
    procedure CreateFastGeometryData(DiscardTurns: WordBool); dispid 153;
    procedure QuadrantLimit; dispid 154;
    function OffsetSpiral(StartDistance: Double; EndDistance: Double; Side: AcamToolSide): IPaths; dispid 155;
    function GetInsideOrIntersecting(const PathsToCheck: IPaths; Flags: Integer): IPaths; dispid 156;
    function SimplifyLineSegments(Tolerance: Double; MaintainArcTangency: WordBool): IPath; dispid 157;
    property TimeForToolPath: Double readonly dispid 158;
    property FeedDistanceForToolPath: Double readonly dispid 159;
    property SpeedType: AcamLatheSpeed dispid 160;
    property FeedType: AcamLatheFeed dispid 161;
    function ValidElementPointForMCComp(X: Double; Y: Double; const Element: IElement; 
                                        ToolDiameter: Double): WordBool; dispid 162;
    function OffsetTemporaryWithoutSrcCheck(Distance: Double; Side: AcamToolSide; 
                                            Corners: AcamCorners): IPaths; dispid 163;
    property ClosedEx: WordBool readonly dispid 164;
    procedure SetBitmap(const FileName: WideString; IsTemporary: WordBool); dispid 165;
    procedure ReverseFillet(Radius: Double); dispid 166;
    function RemoveSmallElements(Length: Double): WordBool; dispid 167;
    property LineWidthCustom: Double dispid 168;
    procedure Skew(Corner: AcamSkewCorner; TargetX: Double; TargetY: Double; MinX: Double; 
                   MinY: Double; MaxX: Double; MaxY: Double); dispid 169;
    procedure SetDashAndGapLengths(DashLength: Double; GapLength: Double); dispid 170;
    procedure GetDashAndGapLengths(out DashLength: Double; out GapLength: Double); dispid 171;
    function PrepareNestToolPath2: WordBool; dispid 172;
    function ValidElementPointForMCCompEx(X: Double; Y: Double; const Element: IElement; 
                                          ToolDiameter: Double): AcamMCCompStartPoint; dispid 173;
    property SawCannedCycle: WordBool readonly dispid 174;
    procedure CopySawCannedCycle(NewGroup: Smallint; XShift: Double; YShift: Double; Angle: Double; 
                                 Mirror: WordBool); dispid 175;
    function GetSawNestPath2(MaterialTop: Double): IPath; dispid 176;
    procedure ReverseSawToolPath; dispid 177;
    property Is5AxisHelical: WordBool readonly dispid 178;
    procedure TBoneFillet(Radius: Double; XDir: Double; YDir: Double); dispid 179;
    procedure SetLeadData(const LeadData: ILeadData); dispid 180;
    property ProcessType: AcamProcessType readonly dispid 181;
    procedure ExtendSawToolPathByDistance(X: Double; Y: Double; Z: Double; Distance: Double; 
                                          allCutLevels: WordBool); dispid 182;
    procedure ExtendSawToolPathToBoundary(X: Double; Y: Double; Z: Double; overExtention: Double; 
                                          allCutLevels: WordBool); dispid 183;
    procedure ExtendSawToolPathToPoint(X: Double; Y: Double; Z: Double; allCutLevels: WordBool); dispid 184;
  end;

// *********************************************************************//
// Interface: ILayer
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {E1881172-47BA-11D2-986F-00104B4AF281}
// *********************************************************************//
  ILayer = interface(IDispatch)
    ['{E1881172-47BA-11D2-986F-00104B4AF281}']
    function Get_Name: WideString; safecall;
    procedure Set_Name(const pVal: WideString); safecall;
    function Get_Visible: WordBool; safecall;
    procedure Set_Visible(pVal: WordBool); safecall;
    function Get_Special: Smallint; safecall;
    function Get_Color: AcamColor; safecall;
    procedure Set_Color(pVal: AcamColor); safecall;
    function Get_LineType: AcamLineType; safecall;
    procedure Set_LineType(pVal: AcamLineType); safecall;
    function Get_Active: WordBool; safecall;
    procedure Set_Active(pVal: WordBool); safecall;
    function GetNext: ILayer; safecall;
    function Get_Geometries: IPaths; safecall;
    procedure Delete; safecall;
    function Get_Lock: WordBool; safecall;
    procedure Set_Lock(pVal: WordBool); safecall;
    function Get_Splines: ISplines; safecall;
    function Get_Text: ITexts; safecall;
    function Get_Attribute(const Index: WideString): OleVariant; safecall;
    procedure Set_Attribute(const Index: WideString; pVal: OleVariant); safecall;
    function GetAttributeCount: Integer; safecall;
    function GetAttributeName(Index: Integer): WideString; safecall;
    procedure DeleteAttribute(const Index: WideString); safecall;
    function Get_LineWidth: Integer; safecall;
    procedure Set_LineWidth(pVal: Integer); safecall;
    function Get_ColorRGB: OLE_COLOR; safecall;
    procedure Set_ColorRGB(pVal: OLE_COLOR); safecall;
    function Get_Drawing: IDrawing; safecall;
    function GetUseDefaultColours: WordBool; safecall;
    procedure UseDefaultColours; safecall;
    procedure SwapOrder(const OtherLayer: ILayer); safecall;
    function Get_DisplayName: WideString; safecall;
    function Get_SolidParts: ISolidParts; safecall;
    function Get_Surfaces: ISurfaces; safecall;
    function Get_LineWidthCustom: Double; safecall;
    procedure Set_LineWidthCustom(pVal: Double); safecall;
    function Get_UserLayer: WordBool; safecall;
    property Name: WideString read Get_Name write Set_Name;
    property Visible: WordBool read Get_Visible write Set_Visible;
    property Special: Smallint read Get_Special;
    property Color: AcamColor read Get_Color write Set_Color;
    property LineType: AcamLineType read Get_LineType write Set_LineType;
    property Active: WordBool read Get_Active write Set_Active;
    property Geometries: IPaths read Get_Geometries;
    property Lock: WordBool read Get_Lock write Set_Lock;
    property Splines: ISplines read Get_Splines;
    property Text: ITexts read Get_Text;
    property Attribute[const Index: WideString]: OleVariant read Get_Attribute write Set_Attribute;
    property LineWidth: Integer read Get_LineWidth write Set_LineWidth;
    property ColorRGB: OLE_COLOR read Get_ColorRGB write Set_ColorRGB;
    property Drawing: IDrawing read Get_Drawing;
    property DisplayName: WideString read Get_DisplayName;
    property SolidParts: ISolidParts read Get_SolidParts;
    property Surfaces: ISurfaces read Get_Surfaces;
    property LineWidthCustom: Double read Get_LineWidthCustom write Set_LineWidthCustom;
    property UserLayer: WordBool read Get_UserLayer;
  end;

// *********************************************************************//
// DispIntf:  ILayerDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {E1881172-47BA-11D2-986F-00104B4AF281}
// *********************************************************************//
  ILayerDisp = dispinterface
    ['{E1881172-47BA-11D2-986F-00104B4AF281}']
    property Name: WideString dispid 1;
    property Visible: WordBool dispid 2;
    property Special: Smallint readonly dispid 3;
    property Color: AcamColor dispid 4;
    property LineType: AcamLineType dispid 5;
    property Active: WordBool dispid 6;
    function GetNext: ILayer; dispid 7;
    property Geometries: IPaths readonly dispid 8;
    procedure Delete; dispid 9;
    property Lock: WordBool dispid 10;
    property Splines: ISplines readonly dispid 11;
    property Text: ITexts readonly dispid 12;
    property Attribute[const Index: WideString]: OleVariant dispid 13;
    function GetAttributeCount: Integer; dispid 14;
    function GetAttributeName(Index: Integer): WideString; dispid 15;
    procedure DeleteAttribute(const Index: WideString); dispid 16;
    property LineWidth: Integer dispid 17;
    property ColorRGB: OLE_COLOR dispid 18;
    property Drawing: IDrawing readonly dispid 19;
    function GetUseDefaultColours: WordBool; dispid 20;
    procedure UseDefaultColours; dispid 21;
    procedure SwapOrder(const OtherLayer: ILayer); dispid 22;
    property DisplayName: WideString readonly dispid 23;
    property SolidParts: ISolidParts readonly dispid 24;
    property Surfaces: ISurfaces readonly dispid 25;
    property LineWidthCustom: Double dispid 26;
    property UserLayer: WordBool readonly dispid 27;
  end;

// *********************************************************************//
// Interface: IPaths
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {AFA20680-8305-11D2-98D1-00104B4AF281}
// *********************************************************************//
  IPaths = interface(IDispatch)
    ['{AFA20680-8305-11D2-98D1-00104B4AF281}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: Integer): IPath; safecall;
    function Get_Count: Integer; safecall;
    procedure Add(const Path: IPath); safecall;
    procedure MoveL(X: Double; Y: Double); safecall;
    function DragMove(const Prompt: WideString; XBase: Double; YBase: Double; Flags: Integer; 
                      const Events: IDragEvents; out XNew: Double; out YNew: Double): Integer; safecall;
    function DragRotate(const Prompt: WideString; XBase: Double; YBase: Double; out Angle: Double): Integer; safecall;
    procedure Set_Selected(Param1: WordBool); safecall;
    procedure GetExtentL(out MinX: Double; out MinY: Double; out MaxX: Double; out MaxY: Double); safecall;
    function Redraw: Smallint; safecall;
    procedure Remove(const Path: IPath); safecall;
    function Duplicate: IPaths; safecall;
    function DragRotate2(const Prompt: WideString; XBase: Double; YBase: Double; 
                         const Events: IDragEvents; out Angle: Double): Integer; safecall;
    procedure JoinGeosQuick(Tolerance: Double); safecall;
    function BreakPath(const Path: IPath): IPaths; safecall;
    procedure Delete; safecall;
    procedure GetExtentXYG(out MinX: Double; out MinY: Double; out MaxX: Double; out MaxY: Double); safecall;
    function GetSawNestPaths: IPaths; safecall;
    function GetSawPlacePaths: IPaths; safecall;
    function Get_Drawing: IDrawing; safecall;
    procedure Append(const Paths: IPaths; First: Integer; Last: Integer); safecall;
    function RunQuery(const FileName: WideString): Integer; safecall;
    function DragMove2(const Prompt: WideString; XBase: Double; YBase: Double; out XNew: Double; 
                       out YNew: Double): Integer; safecall;
    function Create2DConvexHull(Tolerance: Double): IPath; safecall;
    function DragRotate3(const Prompt: WideString; XBase: Double; YBase: Double; 
                         const Events: IDragEvents; out Angle: Double): Integer; safecall;
    procedure Skew(Corner: AcamSkewCorner; TargetX: Double; TargetY: Double); safecall;
    function GetSawNestPaths2(MaterialTop: Double): IPaths; safecall;
    function GetSawPlacePaths2(MaterialTop: Double): IPaths; safecall;
    procedure GetFeedExtentXYG(out MinX: Double; out MinY: Double; out MaxX: Double; 
                               out MaxY: Double); safecall;
    procedure SetZLevels(ZBottom: Double; ZTop: Double); safecall;
    procedure RemoveSelected(Deselect: WordBool); safecall;
    function ExtractSelected(Deselect: WordBool): IPaths; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
    property Selected: WordBool write Set_Selected;
    property Drawing: IDrawing read Get_Drawing;
  end;

// *********************************************************************//
// DispIntf:  IPathsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {AFA20680-8305-11D2-98D1-00104B4AF281}
// *********************************************************************//
  IPathsDisp = dispinterface
    ['{AFA20680-8305-11D2-98D1-00104B4AF281}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: Integer): IPath; dispid 0;
    property Count: Integer readonly dispid 1;
    procedure Add(const Path: IPath); dispid 2;
    procedure MoveL(X: Double; Y: Double); dispid 3;
    function DragMove(const Prompt: WideString; XBase: Double; YBase: Double; Flags: Integer; 
                      const Events: IDragEvents; out XNew: Double; out YNew: Double): Integer; dispid 4;
    function DragRotate(const Prompt: WideString; XBase: Double; YBase: Double; out Angle: Double): Integer; dispid 5;
    property Selected: WordBool writeonly dispid 6;
    procedure GetExtentL(out MinX: Double; out MinY: Double; out MaxX: Double; out MaxY: Double); dispid 7;
    function Redraw: Smallint; dispid 8;
    procedure Remove(const Path: IPath); dispid 9;
    function Duplicate: IPaths; dispid 10;
    function DragRotate2(const Prompt: WideString; XBase: Double; YBase: Double; 
                         const Events: IDragEvents; out Angle: Double): Integer; dispid 11;
    procedure JoinGeosQuick(Tolerance: Double); dispid 12;
    function BreakPath(const Path: IPath): IPaths; dispid 13;
    procedure Delete; dispid 14;
    procedure GetExtentXYG(out MinX: Double; out MinY: Double; out MaxX: Double; out MaxY: Double); dispid 15;
    function GetSawNestPaths: IPaths; dispid 16;
    function GetSawPlacePaths: IPaths; dispid 17;
    property Drawing: IDrawing readonly dispid 18;
    procedure Append(const Paths: IPaths; First: Integer; Last: Integer); dispid 19;
    function RunQuery(const FileName: WideString): Integer; dispid 20;
    function DragMove2(const Prompt: WideString; XBase: Double; YBase: Double; out XNew: Double; 
                       out YNew: Double): Integer; dispid 21;
    function Create2DConvexHull(Tolerance: Double): IPath; dispid 22;
    function DragRotate3(const Prompt: WideString; XBase: Double; YBase: Double; 
                         const Events: IDragEvents; out Angle: Double): Integer; dispid 23;
    procedure Skew(Corner: AcamSkewCorner; TargetX: Double; TargetY: Double); dispid 24;
    function GetSawNestPaths2(MaterialTop: Double): IPaths; dispid 25;
    function GetSawPlacePaths2(MaterialTop: Double): IPaths; dispid 26;
    procedure GetFeedExtentXYG(out MinX: Double; out MinY: Double; out MaxX: Double; 
                               out MaxY: Double); dispid 27;
    procedure SetZLevels(ZBottom: Double; ZTop: Double); dispid 28;
    procedure RemoveSelected(Deselect: WordBool); dispid 29;
    function ExtractSelected(Deselect: WordBool): IPaths; dispid 30;
  end;

// *********************************************************************//
// Interface: IDragEvents
// Flags:     (4560) Hidden Dual NonExtensible OleAutomation Dispatchable
// GUID:      {2305DF30-7966-11D2-829E-0060085800A1}
// *********************************************************************//
  IDragEvents = interface(IDispatch)
    ['{2305DF30-7966-11D2-829E-0060085800A1}']
    function OnDrag(X: Double; Y: Double): Integer; safecall;
    function OnDrag2(X: Double; Y: Double; out XNew: Double; out YNew: Double): Integer; safecall;
    function OnDragRotate(var Angle: Double): Integer; safecall;
  end;

// *********************************************************************//
// DispIntf:  IDragEventsDisp
// Flags:     (4560) Hidden Dual NonExtensible OleAutomation Dispatchable
// GUID:      {2305DF30-7966-11D2-829E-0060085800A1}
// *********************************************************************//
  IDragEventsDisp = dispinterface
    ['{2305DF30-7966-11D2-829E-0060085800A1}']
    function OnDrag(X: Double; Y: Double): Integer; dispid 1;
    function OnDrag2(X: Double; Y: Double; out XNew: Double; out YNew: Double): Integer; dispid 2;
    function OnDragRotate(var Angle: Double): Integer; dispid 3;
  end;

// *********************************************************************//
// Interface: ISplines
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {D7DBEEA0-4D89-11D3-B58E-00C0DF227F4A}
// *********************************************************************//
  ISplines = interface(IDispatch)
    ['{D7DBEEA0-4D89-11D3-B58E-00C0DF227F4A}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: Integer): ISpline; safecall;
    function Get_Count: Integer; safecall;
    function Get_Drawing: IDrawing; safecall;
    procedure Add(const Spline: ISpline); safecall;
    procedure Remove(const Spline: ISpline); safecall;
    procedure Delete; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
    property Drawing: IDrawing read Get_Drawing;
  end;

// *********************************************************************//
// DispIntf:  ISplinesDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {D7DBEEA0-4D89-11D3-B58E-00C0DF227F4A}
// *********************************************************************//
  ISplinesDisp = dispinterface
    ['{D7DBEEA0-4D89-11D3-B58E-00C0DF227F4A}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: Integer): ISpline; dispid 0;
    property Count: Integer readonly dispid 1;
    property Drawing: IDrawing readonly dispid 2;
    procedure Add(const Spline: ISpline); dispid 3;
    procedure Remove(const Spline: ISpline); dispid 4;
    procedure Delete; dispid 5;
  end;

// *********************************************************************//
// Interface: ISpline
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {0691D8C2-4AE8-11D2-9876-00104B4AF281}
// *********************************************************************//
  ISpline = interface(IDispatch)
    ['{0691D8C2-4AE8-11D2-9876-00104B4AF281}']
    function Get_Selected: WordBool; safecall;
    procedure Set_Selected(pVal: WordBool); safecall;
    function CreatePath(Tolerance: Double): IPath; safecall;
    procedure MoveG(X: Double; Y: Double; Z: Double); safecall;
    procedure RotateG(Angle: Double; X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                      Z2: Double); safecall;
    procedure ScaleG(Factor: Double; BaseX: Double; BaseY: Double; BaseZ: Double); safecall;
    procedure MirrorG(const Wp: IWorkPlane); safecall;
    function Get_Visible: WordBool; safecall;
    procedure Set_Visible(pVal: WordBool); safecall;
    function GetLayer: ILayer; safecall;
    procedure SetLayer(const Layer: ILayer); safecall;
    function Redraw: Smallint; safecall;
    function Get_Rational: WordBool; safecall;
    function Get_Periodic: WordBool; safecall;
    function Get_Degree: Smallint; safecall;
    function Get_NumberKnots: Smallint; safecall;
    function Get_NumberVertices: Smallint; safecall;
    function Get_VerticesX: OleVariant; safecall;
    function Get_VerticesY: OleVariant; safecall;
    function Get_VerticesZ: OleVariant; safecall;
    function Get_Weights: OleVariant; safecall;
    function Get_Knots: OleVariant; safecall;
    function Get_MaxS: Double; safecall;
    function Get_MinS: Double; safecall;
    function Get_MaxXL: Double; safecall;
    function Get_MinXL: Double; safecall;
    function Get_MaxYL: Double; safecall;
    function Get_MinYL: Double; safecall;
    function Get_MaxZL: Double; safecall;
    function Get_MinZL: Double; safecall;
    function Get_MaxXG: Double; safecall;
    function Get_MinXG: Double; safecall;
    function Get_MaxYG: Double; safecall;
    function Get_MinYG: Double; safecall;
    function Get_MaxZG: Double; safecall;
    function Get_MinZG: Double; safecall;
    function GetWorkPlane: IWorkPlane; safecall;
    procedure SetWorkPlane(const Wp: IWorkPlane); safecall;
    function EvaluateL(S: Double; Flags: AcamSplineEvaluate): OleVariant; safecall;
    function EvaluateG(S: Double; Flags: AcamSplineEvaluate): OleVariant; safecall;
    procedure Reverse; safecall;
    function Copy: ISpline; safecall;
    procedure RotateL(Angle: Double; BaseX: Double; BaseY: Double); safecall;
    procedure MoveL(X: Double; Y: Double); safecall;
    procedure ScaleL(Factor: Double; BaseX: Double; BaseY: Double); safecall;
    procedure ScaleL2(FactorX: Double; FactorY: Double; BaseX: Double; BaseY: Double); safecall;
    procedure MirrorL(X1: Double; Y1: Double; X2: Double; Y2: Double); safecall;
    function Get_Is3D: WordBool; safecall;
    procedure MoveToDrawing(const NewDrawing: IDrawing); safecall;
    function Get_Attribute(const Index: WideString): OleVariant; safecall;
    procedure Set_Attribute(const Index: WideString; pVal: OleVariant); safecall;
    function GetAttributeCount: Integer; safecall;
    function GetAttributeName(Index: Integer): WideString; safecall;
    procedure DeleteAttribute(const Index: WideString); safecall;
    procedure Delete; safecall;
    function Get_Drawing: IDrawing; safecall;
    function ProjectToWorkPlane(const Wp: IWorkPlane; Direction: AcamProjectDirection): ISpline; safecall;
    function Get_PreviousSelected: WordBool; safecall;
    function Get_FlagForEditableOp: Integer; safecall;
    procedure Set_FlagForEditableOp(pVal: Integer); safecall;
    function CreatePathWithZLevels(Tolerance: Double; DistanceAbove: Double; DistanceBelow: Double): IPath; safecall;
    function IsSame(const Spline2: ISpline): WordBool; safecall;
    property Selected: WordBool read Get_Selected write Set_Selected;
    property Visible: WordBool read Get_Visible write Set_Visible;
    property Rational: WordBool read Get_Rational;
    property Periodic: WordBool read Get_Periodic;
    property Degree: Smallint read Get_Degree;
    property NumberKnots: Smallint read Get_NumberKnots;
    property NumberVertices: Smallint read Get_NumberVertices;
    property VerticesX: OleVariant read Get_VerticesX;
    property VerticesY: OleVariant read Get_VerticesY;
    property VerticesZ: OleVariant read Get_VerticesZ;
    property Weights: OleVariant read Get_Weights;
    property Knots: OleVariant read Get_Knots;
    property MaxS: Double read Get_MaxS;
    property MinS: Double read Get_MinS;
    property MaxXL: Double read Get_MaxXL;
    property MinXL: Double read Get_MinXL;
    property MaxYL: Double read Get_MaxYL;
    property MinYL: Double read Get_MinYL;
    property MaxZL: Double read Get_MaxZL;
    property MinZL: Double read Get_MinZL;
    property MaxXG: Double read Get_MaxXG;
    property MinXG: Double read Get_MinXG;
    property MaxYG: Double read Get_MaxYG;
    property MinYG: Double read Get_MinYG;
    property MaxZG: Double read Get_MaxZG;
    property MinZG: Double read Get_MinZG;
    property Is3D: WordBool read Get_Is3D;
    property Attribute[const Index: WideString]: OleVariant read Get_Attribute write Set_Attribute;
    property Drawing: IDrawing read Get_Drawing;
    property PreviousSelected: WordBool read Get_PreviousSelected;
    property FlagForEditableOp: Integer read Get_FlagForEditableOp write Set_FlagForEditableOp;
  end;

// *********************************************************************//
// DispIntf:  ISplineDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {0691D8C2-4AE8-11D2-9876-00104B4AF281}
// *********************************************************************//
  ISplineDisp = dispinterface
    ['{0691D8C2-4AE8-11D2-9876-00104B4AF281}']
    property Selected: WordBool dispid 1;
    function CreatePath(Tolerance: Double): IPath; dispid 2;
    procedure MoveG(X: Double; Y: Double; Z: Double); dispid 3;
    procedure RotateG(Angle: Double; X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                      Z2: Double); dispid 4;
    procedure ScaleG(Factor: Double; BaseX: Double; BaseY: Double; BaseZ: Double); dispid 5;
    procedure MirrorG(const Wp: IWorkPlane); dispid 6;
    property Visible: WordBool dispid 7;
    function GetLayer: ILayer; dispid 8;
    procedure SetLayer(const Layer: ILayer); dispid 9;
    function Redraw: Smallint; dispid 10;
    property Rational: WordBool readonly dispid 11;
    property Periodic: WordBool readonly dispid 12;
    property Degree: Smallint readonly dispid 13;
    property NumberKnots: Smallint readonly dispid 14;
    property NumberVertices: Smallint readonly dispid 15;
    property VerticesX: OleVariant readonly dispid 16;
    property VerticesY: OleVariant readonly dispid 17;
    property VerticesZ: OleVariant readonly dispid 18;
    property Weights: OleVariant readonly dispid 19;
    property Knots: OleVariant readonly dispid 20;
    property MaxS: Double readonly dispid 21;
    property MinS: Double readonly dispid 22;
    property MaxXL: Double readonly dispid 23;
    property MinXL: Double readonly dispid 24;
    property MaxYL: Double readonly dispid 25;
    property MinYL: Double readonly dispid 26;
    property MaxZL: Double readonly dispid 27;
    property MinZL: Double readonly dispid 28;
    property MaxXG: Double readonly dispid 29;
    property MinXG: Double readonly dispid 30;
    property MaxYG: Double readonly dispid 31;
    property MinYG: Double readonly dispid 32;
    property MaxZG: Double readonly dispid 33;
    property MinZG: Double readonly dispid 34;
    function GetWorkPlane: IWorkPlane; dispid 35;
    procedure SetWorkPlane(const Wp: IWorkPlane); dispid 36;
    function EvaluateL(S: Double; Flags: AcamSplineEvaluate): OleVariant; dispid 37;
    function EvaluateG(S: Double; Flags: AcamSplineEvaluate): OleVariant; dispid 38;
    procedure Reverse; dispid 39;
    function Copy: ISpline; dispid 40;
    procedure RotateL(Angle: Double; BaseX: Double; BaseY: Double); dispid 41;
    procedure MoveL(X: Double; Y: Double); dispid 42;
    procedure ScaleL(Factor: Double; BaseX: Double; BaseY: Double); dispid 43;
    procedure ScaleL2(FactorX: Double; FactorY: Double; BaseX: Double; BaseY: Double); dispid 44;
    procedure MirrorL(X1: Double; Y1: Double; X2: Double; Y2: Double); dispid 45;
    property Is3D: WordBool readonly dispid 46;
    procedure MoveToDrawing(const NewDrawing: IDrawing); dispid 47;
    property Attribute[const Index: WideString]: OleVariant dispid 1003;
    function GetAttributeCount: Integer; dispid 1004;
    function GetAttributeName(Index: Integer): WideString; dispid 1005;
    procedure DeleteAttribute(const Index: WideString); dispid 1006;
    procedure Delete; dispid 1007;
    property Drawing: IDrawing readonly dispid 1008;
    function ProjectToWorkPlane(const Wp: IWorkPlane; Direction: AcamProjectDirection): ISpline; dispid 1009;
    property PreviousSelected: WordBool readonly dispid 1010;
    property FlagForEditableOp: Integer dispid 1016;
    function CreatePathWithZLevels(Tolerance: Double; DistanceAbove: Double; DistanceBelow: Double): IPath; dispid 1017;
    function IsSame(const Spline2: ISpline): WordBool; dispid 1018;
  end;

// *********************************************************************//
// Interface: IWorkPlane
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {93A00BA1-47D0-11D2-826C-0060085800A1}
// *********************************************************************//
  IWorkPlane = interface(IDispatch)
    ['{93A00BA1-47D0-11D2-826C-0060085800A1}']
    function Get_Id: Integer; safecall;
    function Get_UnFolded: WordBool; safecall;
    function Get_Flat: WordBool; safecall;
    function Get_Name: WideString; safecall;
    procedure Set_Name(const pVal: WideString); safecall;
    function Get_PartRad: Double; safecall;
    function Get_PartZ1: Double; safecall;
    function Get_PartZ2: Double; safecall;
    function Get_Code: Integer; safecall;
    procedure Set_Code(pVal: Integer); safecall;
    function Get_IsGlobal: WordBool; safecall;
    function Get_IsIdentity: WordBool; safecall;
    function CreateParallel(Dist: Double): IWorkPlane; safecall;
    procedure SetOrigin(XG: Double; YG: Double; ZG: Double); safecall;
    function Get_Tmat(i: Smallint): Double; safecall;
    function Get_Imat(i: Smallint): Double; safecall;
    function Get_TmatFlat(i: Smallint): Double; safecall;
    function Get_ImatFlat(i: Smallint): Double; safecall;
    function IntersectLine(X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; Z2: Double; 
                           out XP: Double; out YP: Double; out ZP: Double): WordBool; safecall;
    function Get_Geometries: IPaths; safecall;
    function Get_ToolPaths: IPaths; safecall;
    function Get_Attribute(const Index: WideString): OleVariant; safecall;
    procedure Set_Attribute(const Index: WideString; pVal: OleVariant); safecall;
    function Get_Splines: ISplines; safecall;
    function Get_Text: ITexts; safecall;
    function GetAttributeCount: Integer; safecall;
    function GetAttributeName(Index: Integer): WideString; safecall;
    procedure DeleteAttribute(const Index: WideString); safecall;
    procedure MakeLocalAxisHorizontal(LocalX: WordBool; ClockwiseTilt: WordBool); safecall;
    procedure Move(X: Double; Y: Double; Z: Double); safecall;
    procedure SetTmat(T0: Double; T1: Double; T2: Double; T3: Double; T4: Double; T5: Double; 
                      T6: Double; T7: Double; T8: Double; T9: Double; T10: Double; T11: Double); safecall;
    function Get_Drawing: IDrawing; safecall;
    function IntersectPath(const Path: IPath; out XP: OleVariant; out YP: OleVariant; 
                           out ZP: OleVariant): Integer; safecall;
    procedure ConvertCylinderCoords(XLocal: Double; YLocal: Double; ZLocal: Double; 
                                    out XGlobal: Double; out YGlobal: Double; out ZGlobal: Double); safecall;
    procedure MakeLocalAxisHorizontalEx(Type_: AcamPostLocalXorYAxis); safecall;
    function Get_WVF: Integer; safecall;
    function Get_Lock: WordBool; safecall;
    procedure Set_Lock(pVal: WordBool); safecall;
    function IsSame(const Wp: IWorkPlane): WordBool; safecall;
    property Id: Integer read Get_Id;
    property UnFolded: WordBool read Get_UnFolded;
    property Flat: WordBool read Get_Flat;
    property Name: WideString read Get_Name write Set_Name;
    property PartRad: Double read Get_PartRad;
    property PartZ1: Double read Get_PartZ1;
    property PartZ2: Double read Get_PartZ2;
    property Code: Integer read Get_Code write Set_Code;
    property IsGlobal: WordBool read Get_IsGlobal;
    property IsIdentity: WordBool read Get_IsIdentity;
    property Tmat[i: Smallint]: Double read Get_Tmat;
    property Imat[i: Smallint]: Double read Get_Imat;
    property TmatFlat[i: Smallint]: Double read Get_TmatFlat;
    property ImatFlat[i: Smallint]: Double read Get_ImatFlat;
    property Geometries: IPaths read Get_Geometries;
    property ToolPaths: IPaths read Get_ToolPaths;
    property Attribute[const Index: WideString]: OleVariant read Get_Attribute write Set_Attribute;
    property Splines: ISplines read Get_Splines;
    property Text: ITexts read Get_Text;
    property Drawing: IDrawing read Get_Drawing;
    property WVF: Integer read Get_WVF;
    property Lock: WordBool read Get_Lock write Set_Lock;
  end;

// *********************************************************************//
// DispIntf:  IWorkPlaneDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {93A00BA1-47D0-11D2-826C-0060085800A1}
// *********************************************************************//
  IWorkPlaneDisp = dispinterface
    ['{93A00BA1-47D0-11D2-826C-0060085800A1}']
    property Id: Integer readonly dispid 1;
    property UnFolded: WordBool readonly dispid 2;
    property Flat: WordBool readonly dispid 3;
    property Name: WideString dispid 4;
    property PartRad: Double readonly dispid 5;
    property PartZ1: Double readonly dispid 6;
    property PartZ2: Double readonly dispid 7;
    property Code: Integer dispid 8;
    property IsGlobal: WordBool readonly dispid 9;
    property IsIdentity: WordBool readonly dispid 10;
    function CreateParallel(Dist: Double): IWorkPlane; dispid 11;
    procedure SetOrigin(XG: Double; YG: Double; ZG: Double); dispid 12;
    property Tmat[i: Smallint]: Double readonly dispid 13;
    property Imat[i: Smallint]: Double readonly dispid 14;
    property TmatFlat[i: Smallint]: Double readonly dispid 15;
    property ImatFlat[i: Smallint]: Double readonly dispid 16;
    function IntersectLine(X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; Z2: Double; 
                           out XP: Double; out YP: Double; out ZP: Double): WordBool; dispid 1001;
    property Geometries: IPaths readonly dispid 17;
    property ToolPaths: IPaths readonly dispid 18;
    property Attribute[const Index: WideString]: OleVariant dispid 19;
    property Splines: ISplines readonly dispid 20;
    property Text: ITexts readonly dispid 21;
    function GetAttributeCount: Integer; dispid 22;
    function GetAttributeName(Index: Integer): WideString; dispid 23;
    procedure DeleteAttribute(const Index: WideString); dispid 24;
    procedure MakeLocalAxisHorizontal(LocalX: WordBool; ClockwiseTilt: WordBool); dispid 25;
    procedure Move(X: Double; Y: Double; Z: Double); dispid 26;
    procedure SetTmat(T0: Double; T1: Double; T2: Double; T3: Double; T4: Double; T5: Double; 
                      T6: Double; T7: Double; T8: Double; T9: Double; T10: Double; T11: Double); dispid 27;
    property Drawing: IDrawing readonly dispid 28;
    function IntersectPath(const Path: IPath; out XP: OleVariant; out YP: OleVariant; 
                           out ZP: OleVariant): Integer; dispid 29;
    procedure ConvertCylinderCoords(XLocal: Double; YLocal: Double; ZLocal: Double; 
                                    out XGlobal: Double; out YGlobal: Double; out ZGlobal: Double); dispid 30;
    procedure MakeLocalAxisHorizontalEx(Type_: AcamPostLocalXorYAxis); dispid 31;
    property WVF: Integer readonly dispid 32;
    property Lock: WordBool dispid 33;
    function IsSame(const Wp: IWorkPlane): WordBool; dispid 34;
  end;

// *********************************************************************//
// Interface: ITexts
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {8A797EB1-A83F-11D4-B755-00C0DF227F4A}
// *********************************************************************//
  ITexts = interface(IDispatch)
    ['{8A797EB1-A83F-11D4-B755-00C0DF227F4A}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: Integer): IText; safecall;
    function Get_Count: Integer; safecall;
    procedure Add(const Text: IText); safecall;
    procedure MoveL(X: Double; Y: Double); safecall;
    procedure Set_Selected(Param1: WordBool); safecall;
    function Redraw: Smallint; safecall;
    procedure Remove(const Text: IText); safecall;
    function Duplicate: ITexts; safecall;
    function Get_Drawing: IDrawing; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
    property Selected: WordBool write Set_Selected;
    property Drawing: IDrawing read Get_Drawing;
  end;

// *********************************************************************//
// DispIntf:  ITextsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {8A797EB1-A83F-11D4-B755-00C0DF227F4A}
// *********************************************************************//
  ITextsDisp = dispinterface
    ['{8A797EB1-A83F-11D4-B755-00C0DF227F4A}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: Integer): IText; dispid 0;
    property Count: Integer readonly dispid 1;
    procedure Add(const Text: IText); dispid 2;
    procedure MoveL(X: Double; Y: Double); dispid 3;
    property Selected: WordBool writeonly dispid 6;
    function Redraw: Smallint; dispid 8;
    procedure Remove(const Text: IText); dispid 9;
    function Duplicate: ITexts; dispid 10;
    property Drawing: IDrawing readonly dispid 11;
  end;

// *********************************************************************//
// Interface: IText
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {1F2CBFE0-A785-11D4-B754-00C0DF227F4A}
// *********************************************************************//
  IText = interface(IDispatch)
    ['{1F2CBFE0-A785-11D4-B754-00C0DF227F4A}']
    function Get_Selected: WordBool; safecall;
    procedure Set_Selected(pVal: WordBool); safecall;
    function Get_Visible: WordBool; safecall;
    procedure Set_Visible(pVal: WordBool); safecall;
    function GetLayer: ILayer; safecall;
    procedure SetLayer(const Layer: ILayer); safecall;
    function Redraw: Smallint; safecall;
    function GetWorkPlane: IWorkPlane; safecall;
    procedure SetWorkPlane(const Wp: IWorkPlane); safecall;
    function Get_Lines: ITextLines; safecall;
    function Get_LocationX: Double; safecall;
    procedure Set_LocationX(pVal: Double); safecall;
    function Get_LocationY: Double; safecall;
    procedure Set_LocationY(pVal: Double); safecall;
    function Get_Font: WideString; safecall;
    procedure Set_Font(const pVal: WideString); safecall;
    function Get_Height: Double; safecall;
    procedure Set_Height(pVal: Double); safecall;
    function Get_SpaceWidth: Double; safecall;
    procedure Set_SpaceWidth(pVal: Double); safecall;
    function Get_Spacing: Double; safecall;
    procedure Set_Spacing(pVal: Double); safecall;
    function Get_LineSpacing: Double; safecall;
    procedure Set_LineSpacing(pVal: Double); safecall;
    function Get_Rotation: Double; safecall;
    procedure Set_Rotation(pVal: Double); safecall;
    function Get_Bold: WordBool; safecall;
    procedure Set_Bold(pVal: WordBool); safecall;
    function Get_Italic: WordBool; safecall;
    procedure Set_Italic(pVal: WordBool); safecall;
    function Get_Justify: AcamJustifyType; safecall;
    procedure Set_Justify(pVal: AcamJustifyType); safecall;
    function Get_Reverse: WordBool; safecall;
    procedure Set_Reverse(pVal: WordBool); safecall;
    function Get_BaseLine: IPath; safecall;
    function Get_MaxXL: Double; safecall;
    function Get_MinXL: Double; safecall;
    function Get_MaxYL: Double; safecall;
    function Get_MinYL: Double; safecall;
    procedure Erase; safecall;
    procedure AddText(const Text: WideString); safecall;
    function ConvertToGeometry: IPaths; safecall;
    function Get_Group: Smallint; safecall;
    procedure Set_Group(pVal: Smallint); safecall;
    function Copy: IText; safecall;
    procedure MoveL(X: Double; Y: Double); safecall;
    procedure MoveG(X: Double; Y: Double; Z: Double); safecall;
    procedure RotateL(Angle: Double; BaseX: Double; BaseY: Double); safecall;
    procedure RotateG(Angle: Double; X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                      Z2: Double); safecall;
    procedure ScaleL(Factor: Double; BaseX: Double; BaseY: Double); safecall;
    function ConvertToTemporaryGeometry: IPaths; safecall;
    function Get_CharacterWidthScale: Double; safecall;
    procedure Set_CharacterWidthScale(pVal: Double); safecall;
    function Get_ItalicAngle: Smallint; safecall;
    procedure Set_ItalicAngle(pVal: Smallint); safecall;
    function Get_Attribute(const Index: WideString): OleVariant; safecall;
    procedure Set_Attribute(const Index: WideString; pVal: OleVariant); safecall;
    function GetAttributeCount: Integer; safecall;
    function GetAttributeName(Index: Integer): WideString; safecall;
    procedure DeleteAttribute(const Index: WideString); safecall;
    procedure SaveForUndo; safecall;
    procedure MoveToDrawing(const NewDrawing: IDrawing); safecall;
    function CopyTemporary: IText; safecall;
    procedure StoreTemporary; safecall;
    procedure Delete; safecall;
    function Get_IsDimension: WordBool; safecall;
    function Get_Drawing: IDrawing; safecall;
    procedure UpdateGUISettings; safecall;
    function Get_PreviousSelected: WordBool; safecall;
    function Get_ColorRGB: OLE_COLOR; safecall;
    procedure Set_ColorRGB(pVal: OLE_COLOR); safecall;
    property Selected: WordBool read Get_Selected write Set_Selected;
    property Visible: WordBool read Get_Visible write Set_Visible;
    property Lines: ITextLines read Get_Lines;
    property LocationX: Double read Get_LocationX write Set_LocationX;
    property LocationY: Double read Get_LocationY write Set_LocationY;
    property Font: WideString read Get_Font write Set_Font;
    property Height: Double read Get_Height write Set_Height;
    property SpaceWidth: Double read Get_SpaceWidth write Set_SpaceWidth;
    property Spacing: Double read Get_Spacing write Set_Spacing;
    property LineSpacing: Double read Get_LineSpacing write Set_LineSpacing;
    property Rotation: Double read Get_Rotation write Set_Rotation;
    property Bold: WordBool read Get_Bold write Set_Bold;
    property Italic: WordBool read Get_Italic write Set_Italic;
    property Justify: AcamJustifyType read Get_Justify write Set_Justify;
    property Reverse: WordBool read Get_Reverse write Set_Reverse;
    property BaseLine: IPath read Get_BaseLine;
    property MaxXL: Double read Get_MaxXL;
    property MinXL: Double read Get_MinXL;
    property MaxYL: Double read Get_MaxYL;
    property MinYL: Double read Get_MinYL;
    property Group: Smallint read Get_Group write Set_Group;
    property CharacterWidthScale: Double read Get_CharacterWidthScale write Set_CharacterWidthScale;
    property ItalicAngle: Smallint read Get_ItalicAngle write Set_ItalicAngle;
    property Attribute[const Index: WideString]: OleVariant read Get_Attribute write Set_Attribute;
    property IsDimension: WordBool read Get_IsDimension;
    property Drawing: IDrawing read Get_Drawing;
    property PreviousSelected: WordBool read Get_PreviousSelected;
    property ColorRGB: OLE_COLOR read Get_ColorRGB write Set_ColorRGB;
  end;

// *********************************************************************//
// DispIntf:  ITextDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {1F2CBFE0-A785-11D4-B754-00C0DF227F4A}
// *********************************************************************//
  ITextDisp = dispinterface
    ['{1F2CBFE0-A785-11D4-B754-00C0DF227F4A}']
    property Selected: WordBool dispid 1;
    property Visible: WordBool dispid 7;
    function GetLayer: ILayer; dispid 8;
    procedure SetLayer(const Layer: ILayer); dispid 9;
    function Redraw: Smallint; dispid 10;
    function GetWorkPlane: IWorkPlane; dispid 35;
    procedure SetWorkPlane(const Wp: IWorkPlane); dispid 36;
    property Lines: ITextLines readonly dispid 37;
    property LocationX: Double dispid 38;
    property LocationY: Double dispid 39;
    property Font: WideString dispid 40;
    property Height: Double dispid 41;
    property SpaceWidth: Double dispid 42;
    property Spacing: Double dispid 43;
    property LineSpacing: Double dispid 44;
    property Rotation: Double dispid 45;
    property Bold: WordBool dispid 46;
    property Italic: WordBool dispid 47;
    property Justify: AcamJustifyType dispid 48;
    property Reverse: WordBool dispid 49;
    property BaseLine: IPath readonly dispid 50;
    property MaxXL: Double readonly dispid 51;
    property MinXL: Double readonly dispid 52;
    property MaxYL: Double readonly dispid 53;
    property MinYL: Double readonly dispid 54;
    procedure Erase; dispid 55;
    procedure AddText(const Text: WideString); dispid 56;
    function ConvertToGeometry: IPaths; dispid 57;
    property Group: Smallint dispid 58;
    function Copy: IText; dispid 59;
    procedure MoveL(X: Double; Y: Double); dispid 60;
    procedure MoveG(X: Double; Y: Double; Z: Double); dispid 61;
    procedure RotateL(Angle: Double; BaseX: Double; BaseY: Double); dispid 62;
    procedure RotateG(Angle: Double; X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                      Z2: Double); dispid 63;
    procedure ScaleL(Factor: Double; BaseX: Double; BaseY: Double); dispid 64;
    function ConvertToTemporaryGeometry: IPaths; dispid 65;
    property CharacterWidthScale: Double dispid 66;
    property ItalicAngle: Smallint dispid 67;
    property Attribute[const Index: WideString]: OleVariant dispid 1015;
    function GetAttributeCount: Integer; dispid 1016;
    function GetAttributeName(Index: Integer): WideString; dispid 1017;
    procedure DeleteAttribute(const Index: WideString); dispid 1020;
    procedure SaveForUndo; dispid 68;
    procedure MoveToDrawing(const NewDrawing: IDrawing); dispid 69;
    function CopyTemporary: IText; dispid 70;
    procedure StoreTemporary; dispid 71;
    procedure Delete; dispid 72;
    property IsDimension: WordBool readonly dispid 73;
    property Drawing: IDrawing readonly dispid 74;
    procedure UpdateGUISettings; dispid 75;
    property PreviousSelected: WordBool readonly dispid 76;
    property ColorRGB: OLE_COLOR dispid 77;
  end;

// *********************************************************************//
// Interface: ITextLines
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {8A797EB5-A83F-11D4-B755-00C0DF227F4A}
// *********************************************************************//
  ITextLines = interface(IDispatch)
    ['{8A797EB5-A83F-11D4-B755-00C0DF227F4A}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: Integer): ITextLine; safecall;
    function Get_Count: Integer; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
  end;

// *********************************************************************//
// DispIntf:  ITextLinesDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {8A797EB5-A83F-11D4-B755-00C0DF227F4A}
// *********************************************************************//
  ITextLinesDisp = dispinterface
    ['{8A797EB5-A83F-11D4-B755-00C0DF227F4A}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: Integer): ITextLine; dispid 0;
    property Count: Integer readonly dispid 1;
  end;

// *********************************************************************//
// Interface: ITextLine
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {8A797EB3-A83F-11D4-B755-00C0DF227F4A}
// *********************************************************************//
  ITextLine = interface(IDispatch)
    ['{8A797EB3-A83F-11D4-B755-00C0DF227F4A}']
    function Get_Text: WideString; safecall;
    procedure Set_Text(const pVal: WideString); safecall;
    property Text: WideString read Get_Text write Set_Text;
  end;

// *********************************************************************//
// DispIntf:  ITextLineDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {8A797EB3-A83F-11D4-B755-00C0DF227F4A}
// *********************************************************************//
  ITextLineDisp = dispinterface
    ['{8A797EB3-A83F-11D4-B755-00C0DF227F4A}']
    property Text: WideString dispid 1;
  end;

// *********************************************************************//
// Interface: ISolidParts
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {7AB8ACCC-D93B-4F93-8299-DA64311E6BA5}
// *********************************************************************//
  ISolidParts = interface(IDispatch)
    ['{7AB8ACCC-D93B-4F93-8299-DA64311E6BA5}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: Integer): ISolidPart; safecall;
    function Get_Count: Integer; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
  end;

// *********************************************************************//
// DispIntf:  ISolidPartsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {7AB8ACCC-D93B-4F93-8299-DA64311E6BA5}
// *********************************************************************//
  ISolidPartsDisp = dispinterface
    ['{7AB8ACCC-D93B-4F93-8299-DA64311E6BA5}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: Integer): ISolidPart; dispid 0;
    property Count: Integer readonly dispid 1;
  end;

// *********************************************************************//
// Interface: ISolidPart
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {7BE114F4-5068-4B93-936B-0225080535EF}
// *********************************************************************//
  ISolidPart = interface(IDispatch)
    ['{7BE114F4-5068-4B93-936B-0225080535EF}']
    function Get_Version: Integer; safecall;
    function Get_Name: WideString; safecall;
    procedure Set_Name(const pVal: WideString); safecall;
    function Get_Visible: WordBool; safecall;
    procedure Set_Visible(pVal: WordBool); safecall;
    function Get_Selected: WordBool; safecall;
    procedure Set_Selected(pVal: WordBool); safecall;
    function Get_MaxX: Double; safecall;
    function Get_MinX: Double; safecall;
    function Get_MaxY: Double; safecall;
    function Get_MinY: Double; safecall;
    function Get_MaxZ: Double; safecall;
    function Get_MinZ: Double; safecall;
    function Get_Attribute(const Index: WideString): OleVariant; safecall;
    procedure Set_Attribute(const Index: WideString; pVal: OleVariant); safecall;
    function GetAttributeCount: Integer; safecall;
    function GetAttributeName(Index: Integer): WideString; safecall;
    procedure DeleteAttribute(const Index: WideString); safecall;
    procedure DrawOpengl(Tolerance: Double; Flags: Integer); safecall;
    function TestPick(XPoint: Double; YPoint: Double; ZPoint: Double; XDir: Double; YDir: Double; 
                      ZDir: Double; out pXClosest: Double; out pYClosest: Double; 
                      out pZClosest: Double): WordBool; safecall;
    procedure Set_VisibleNoInvalidate(Param1: WordBool); safecall;
    function IsSame(const Part2: ISolidPart): WordBool; safecall;
    function Get_Facets(Tolerance: Double): OleVariant; safecall;
    function Get_DisplayListInvalidFaces: WordBool; safecall;
    procedure Set_DisplayListInvalidFaces(pVal: WordBool); safecall;
    function Get_DisplayListIDFaces: Integer; safecall;
    procedure Set_DisplayListIDFaces(pVal: Integer); safecall;
    function Get_DisplayListInvalidEdges: WordBool; safecall;
    procedure Set_DisplayListInvalidEdges(pVal: WordBool); safecall;
    function Get_DisplayListIDEdges: Integer; safecall;
    procedure Set_DisplayListIDEdges(pVal: Integer); safecall;
    procedure DrawOpenglFaces(Tolerance: Double; Flags: Integer); safecall;
    procedure DrawOpenglEdges(Tolerance: Double; Flags: Integer); safecall;
    function Get_WantEdgesInShadedMode: WordBool; safecall;
    function Get_VisibilityOffsetMultiplier: Double; safecall;
    function Get_PreviousSelected: WordBool; safecall;
    function Get_FlagForEditableOp: Integer; safecall;
    procedure Set_FlagForEditableOp(pVal: Integer); safecall;
    function Get_ViewOnly: WordBool; safecall;
    function Get_AddInGUID: WideString; safecall;
    function GetLayer: ILayer; safecall;
    procedure SetLayer(const Layer: ILayer); safecall;
    function Get_Drawing: IDrawing; safecall;
    procedure MoveToDrawing(const NewDrawing: IDrawing); safecall;
    function Copy: ISolidPart; safecall;
    function Get_ColorRGB: OLE_COLOR; safecall;
    function Get_Properties: WideString; safecall;
    property Version: Integer read Get_Version;
    property Name: WideString read Get_Name write Set_Name;
    property Visible: WordBool read Get_Visible write Set_Visible;
    property Selected: WordBool read Get_Selected write Set_Selected;
    property MaxX: Double read Get_MaxX;
    property MinX: Double read Get_MinX;
    property MaxY: Double read Get_MaxY;
    property MinY: Double read Get_MinY;
    property MaxZ: Double read Get_MaxZ;
    property MinZ: Double read Get_MinZ;
    property Attribute[const Index: WideString]: OleVariant read Get_Attribute write Set_Attribute;
    property VisibleNoInvalidate: WordBool write Set_VisibleNoInvalidate;
    property Facets[Tolerance: Double]: OleVariant read Get_Facets;
    property DisplayListInvalidFaces: WordBool read Get_DisplayListInvalidFaces write Set_DisplayListInvalidFaces;
    property DisplayListIDFaces: Integer read Get_DisplayListIDFaces write Set_DisplayListIDFaces;
    property DisplayListInvalidEdges: WordBool read Get_DisplayListInvalidEdges write Set_DisplayListInvalidEdges;
    property DisplayListIDEdges: Integer read Get_DisplayListIDEdges write Set_DisplayListIDEdges;
    property WantEdgesInShadedMode: WordBool read Get_WantEdgesInShadedMode;
    property VisibilityOffsetMultiplier: Double read Get_VisibilityOffsetMultiplier;
    property PreviousSelected: WordBool read Get_PreviousSelected;
    property FlagForEditableOp: Integer read Get_FlagForEditableOp write Set_FlagForEditableOp;
    property ViewOnly: WordBool read Get_ViewOnly;
    property AddInGUID: WideString read Get_AddInGUID;
    property Drawing: IDrawing read Get_Drawing;
    property ColorRGB: OLE_COLOR read Get_ColorRGB;
    property Properties: WideString read Get_Properties;
  end;

// *********************************************************************//
// DispIntf:  ISolidPartDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {7BE114F4-5068-4B93-936B-0225080535EF}
// *********************************************************************//
  ISolidPartDisp = dispinterface
    ['{7BE114F4-5068-4B93-936B-0225080535EF}']
    property Version: Integer readonly dispid 1;
    property Name: WideString dispid 2;
    property Visible: WordBool dispid 3;
    property Selected: WordBool dispid 4;
    property MaxX: Double readonly dispid 5;
    property MinX: Double readonly dispid 6;
    property MaxY: Double readonly dispid 7;
    property MinY: Double readonly dispid 8;
    property MaxZ: Double readonly dispid 9;
    property MinZ: Double readonly dispid 10;
    property Attribute[const Index: WideString]: OleVariant dispid 11;
    function GetAttributeCount: Integer; dispid 12;
    function GetAttributeName(Index: Integer): WideString; dispid 13;
    procedure DeleteAttribute(const Index: WideString); dispid 14;
    procedure DrawOpengl(Tolerance: Double; Flags: Integer); dispid 15;
    function TestPick(XPoint: Double; YPoint: Double; ZPoint: Double; XDir: Double; YDir: Double; 
                      ZDir: Double; out pXClosest: Double; out pYClosest: Double; 
                      out pZClosest: Double): WordBool; dispid 16;
    property VisibleNoInvalidate: WordBool writeonly dispid 17;
    function IsSame(const Part2: ISolidPart): WordBool; dispid 18;
    property Facets[Tolerance: Double]: OleVariant readonly dispid 19;
    property DisplayListInvalidFaces: WordBool dispid 20;
    property DisplayListIDFaces: Integer dispid 21;
    property DisplayListInvalidEdges: WordBool dispid 22;
    property DisplayListIDEdges: Integer dispid 23;
    procedure DrawOpenglFaces(Tolerance: Double; Flags: Integer); dispid 24;
    procedure DrawOpenglEdges(Tolerance: Double; Flags: Integer); dispid 25;
    property WantEdgesInShadedMode: WordBool readonly dispid 26;
    property VisibilityOffsetMultiplier: Double readonly dispid 27;
    property PreviousSelected: WordBool readonly dispid 28;
    property FlagForEditableOp: Integer dispid 29;
    property ViewOnly: WordBool readonly dispid 30;
    property AddInGUID: WideString readonly dispid 31;
    function GetLayer: ILayer; dispid 32;
    procedure SetLayer(const Layer: ILayer); dispid 33;
    property Drawing: IDrawing readonly dispid 34;
    procedure MoveToDrawing(const NewDrawing: IDrawing); dispid 35;
    function Copy: ISolidPart; dispid 36;
    property ColorRGB: OLE_COLOR readonly dispid 37;
    property Properties: WideString readonly dispid 38;
  end;

// *********************************************************************//
// Interface: ISurfaces
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {DE21E4A0-5421-11D3-B597-00C0DF227F4A}
// *********************************************************************//
  ISurfaces = interface(IDispatch)
    ['{DE21E4A0-5421-11D3-B597-00C0DF227F4A}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: Integer): ISurface; safecall;
    function Get_Count: Integer; safecall;
    function Get_Drawing: IDrawing; safecall;
    procedure Add(const Surface: ISurface); safecall;
    procedure Remove(const Surface: ISurface); safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
    property Drawing: IDrawing read Get_Drawing;
  end;

// *********************************************************************//
// DispIntf:  ISurfacesDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {DE21E4A0-5421-11D3-B597-00C0DF227F4A}
// *********************************************************************//
  ISurfacesDisp = dispinterface
    ['{DE21E4A0-5421-11D3-B597-00C0DF227F4A}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: Integer): ISurface; dispid 0;
    property Count: Integer readonly dispid 1;
    property Drawing: IDrawing readonly dispid 2;
    procedure Add(const Surface: ISurface); dispid 3;
    procedure Remove(const Surface: ISurface); dispid 4;
  end;

// *********************************************************************//
// Interface: ISurface
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {0691D8C4-4AE8-11D2-9876-00104B4AF281}
// *********************************************************************//
  ISurface = interface(IDispatch)
    ['{0691D8C4-4AE8-11D2-9876-00104B4AF281}']
    function Get_Selected: WordBool; safecall;
    procedure Set_Selected(pVal: WordBool); safecall;
    procedure MoveG(X: Double; Y: Double; Z: Double); safecall;
    procedure RotateG(Angle: Double; X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                      Z2: Double); safecall;
    procedure ScaleG(FactorX: Double; FactorY: Double; FactorZ: Double; BaseX: Double; 
                     BaseY: Double; BaseZ: Double); safecall;
    procedure MirrorG(const Wp: IWorkPlane); safecall;
    function Get_Visible: WordBool; safecall;
    procedure Set_Visible(pVal: WordBool); safecall;
    function GetLayer: ILayer; safecall;
    procedure SetLayer(const Layer: ILayer); safecall;
    function Redraw: Smallint; safecall;
    function Get_Rational: WordBool; safecall;
    function Get_Trimmed: WordBool; safecall;
    function Get_Target: WordBool; safecall;
    function Get_PeriodicS: WordBool; safecall;
    function Get_PeriodicT: WordBool; safecall;
    function Get_DegreeS: Smallint; safecall;
    function Get_DegreeT: Smallint; safecall;
    function Get_NumberKnotsS: Smallint; safecall;
    function Get_NumberKnotsT: Smallint; safecall;
    function Get_NumberVerticesS: Smallint; safecall;
    function Get_NumberVerticesT: Smallint; safecall;
    function Get_VerticesX: OleVariant; safecall;
    function Get_VerticesY: OleVariant; safecall;
    function Get_VerticesZ: OleVariant; safecall;
    function Get_Weights: OleVariant; safecall;
    function Get_KnotsS: OleVariant; safecall;
    function Get_KnotsT: OleVariant; safecall;
    function Get_MaxX: Double; safecall;
    function Get_MinX: Double; safecall;
    function Get_MaxY: Double; safecall;
    function Get_MinY: Double; safecall;
    function Get_MaxZ: Double; safecall;
    function Get_MinZ: Double; safecall;
    function Get_MaxS: Double; safecall;
    function Get_MinS: Double; safecall;
    function Get_MaxT: Double; safecall;
    function Get_MinT: Double; safecall;
    function Get_TrimBoundarys: ITrimBoundarys; safecall;
    function Evaluate(S: Double; T: Double; Flags: AcamSplineEvaluate): OleVariant; safecall;
    function IsPointTrimmed(S: Double; T: Double): WordBool; safecall;
    procedure Reverse; safecall;
    function Copy: ISurface; safecall;
    procedure SetToolSideAuto; safecall;
    function Get_FacetsForShading: OleVariant; safecall;
    procedure Set_FacetsForShading(pVal: OleVariant); safecall;
    function Get_FacetsForMachining: OleVariant; safecall;
    procedure Set_FacetsForMachining(pVal: OleVariant); safecall;
    function Get_McFacetsTolerance: Double; safecall;
    procedure Set_McFacetsTolerance(pVal: Double); safecall;
    function IntersectLine(X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; Z2: Double; 
                           out XP: Double; out YP: Double; out ZP: Double; out S: Double; 
                           out T: Double): WordBool; safecall;
    procedure GenerateFacets(Tolerance: Double; Type_: AcamFacetType); safecall;
    procedure Set_CheckFoul(Param1: WordBool); safecall;
    procedure MoveToDrawing(const NewDrawing: IDrawing); safecall;
    procedure TrimWithPath(const Path: IPath); safecall;
    procedure FinishTrimming; safecall;
    function Get_Attribute(const Index: WideString): OleVariant; safecall;
    procedure Set_Attribute(const Index: WideString; pVal: OleVariant); safecall;
    function GetAttributeCount: Integer; safecall;
    function GetAttributeName(Index: Integer): WideString; safecall;
    procedure DeleteAttribute(const Index: WideString); safecall;
    function SplinesFromEdges: ISplines; safecall;
    procedure Extend(Distance: Double); safecall;
    procedure UnTrim; safecall;
    function Offset(Distance: Double): ISurface; safecall;
    procedure Delete; safecall;
    function GetClosestPoint(X: Double; Y: Double; Z: Double; out XP: Double; out YP: Double; 
                             out ZP: Double; out S: Double; out T: Double): WordBool; safecall;
    function Get_Group: Smallint; safecall;
    procedure Set_Group(pVal: Smallint); safecall;
    function Get_Drawing: IDrawing; safecall;
    function Get_PreviousSelected: WordBool; safecall;
    function Get_FlagForEditableOp: Integer; safecall;
    procedure Set_FlagForEditableOp(pVal: Integer); safecall;
    function IsSame(const Surface2: ISurface): WordBool; safecall;
    procedure SetEmpty(Val: WordBool); safecall;
    function Get_ShadingFacetsTolerance: Double; safecall;
    property Selected: WordBool read Get_Selected write Set_Selected;
    property Visible: WordBool read Get_Visible write Set_Visible;
    property Rational: WordBool read Get_Rational;
    property Trimmed: WordBool read Get_Trimmed;
    property Target: WordBool read Get_Target;
    property PeriodicS: WordBool read Get_PeriodicS;
    property PeriodicT: WordBool read Get_PeriodicT;
    property DegreeS: Smallint read Get_DegreeS;
    property DegreeT: Smallint read Get_DegreeT;
    property NumberKnotsS: Smallint read Get_NumberKnotsS;
    property NumberKnotsT: Smallint read Get_NumberKnotsT;
    property NumberVerticesS: Smallint read Get_NumberVerticesS;
    property NumberVerticesT: Smallint read Get_NumberVerticesT;
    property VerticesX: OleVariant read Get_VerticesX;
    property VerticesY: OleVariant read Get_VerticesY;
    property VerticesZ: OleVariant read Get_VerticesZ;
    property Weights: OleVariant read Get_Weights;
    property KnotsS: OleVariant read Get_KnotsS;
    property KnotsT: OleVariant read Get_KnotsT;
    property MaxX: Double read Get_MaxX;
    property MinX: Double read Get_MinX;
    property MaxY: Double read Get_MaxY;
    property MinY: Double read Get_MinY;
    property MaxZ: Double read Get_MaxZ;
    property MinZ: Double read Get_MinZ;
    property MaxS: Double read Get_MaxS;
    property MinS: Double read Get_MinS;
    property MaxT: Double read Get_MaxT;
    property MinT: Double read Get_MinT;
    property TrimBoundarys: ITrimBoundarys read Get_TrimBoundarys;
    property FacetsForShading: OleVariant read Get_FacetsForShading write Set_FacetsForShading;
    property FacetsForMachining: OleVariant read Get_FacetsForMachining write Set_FacetsForMachining;
    property McFacetsTolerance: Double read Get_McFacetsTolerance write Set_McFacetsTolerance;
    property CheckFoul: WordBool write Set_CheckFoul;
    property Attribute[const Index: WideString]: OleVariant read Get_Attribute write Set_Attribute;
    property Group: Smallint read Get_Group write Set_Group;
    property Drawing: IDrawing read Get_Drawing;
    property PreviousSelected: WordBool read Get_PreviousSelected;
    property FlagForEditableOp: Integer read Get_FlagForEditableOp write Set_FlagForEditableOp;
    property ShadingFacetsTolerance: Double read Get_ShadingFacetsTolerance;
  end;

// *********************************************************************//
// DispIntf:  ISurfaceDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {0691D8C4-4AE8-11D2-9876-00104B4AF281}
// *********************************************************************//
  ISurfaceDisp = dispinterface
    ['{0691D8C4-4AE8-11D2-9876-00104B4AF281}']
    property Selected: WordBool dispid 1;
    procedure MoveG(X: Double; Y: Double; Z: Double); dispid 2;
    procedure RotateG(Angle: Double; X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                      Z2: Double); dispid 3;
    procedure ScaleG(FactorX: Double; FactorY: Double; FactorZ: Double; BaseX: Double; 
                     BaseY: Double; BaseZ: Double); dispid 4;
    procedure MirrorG(const Wp: IWorkPlane); dispid 5;
    property Visible: WordBool dispid 6;
    function GetLayer: ILayer; dispid 7;
    procedure SetLayer(const Layer: ILayer); dispid 8;
    function Redraw: Smallint; dispid 9;
    property Rational: WordBool readonly dispid 10;
    property Trimmed: WordBool readonly dispid 11;
    property Target: WordBool readonly dispid 12;
    property PeriodicS: WordBool readonly dispid 13;
    property PeriodicT: WordBool readonly dispid 14;
    property DegreeS: Smallint readonly dispid 15;
    property DegreeT: Smallint readonly dispid 16;
    property NumberKnotsS: Smallint readonly dispid 17;
    property NumberKnotsT: Smallint readonly dispid 18;
    property NumberVerticesS: Smallint readonly dispid 19;
    property NumberVerticesT: Smallint readonly dispid 20;
    property VerticesX: OleVariant readonly dispid 21;
    property VerticesY: OleVariant readonly dispid 22;
    property VerticesZ: OleVariant readonly dispid 23;
    property Weights: OleVariant readonly dispid 24;
    property KnotsS: OleVariant readonly dispid 25;
    property KnotsT: OleVariant readonly dispid 26;
    property MaxX: Double readonly dispid 27;
    property MinX: Double readonly dispid 28;
    property MaxY: Double readonly dispid 29;
    property MinY: Double readonly dispid 30;
    property MaxZ: Double readonly dispid 31;
    property MinZ: Double readonly dispid 32;
    property MaxS: Double readonly dispid 33;
    property MinS: Double readonly dispid 34;
    property MaxT: Double readonly dispid 35;
    property MinT: Double readonly dispid 36;
    property TrimBoundarys: ITrimBoundarys readonly dispid 37;
    function Evaluate(S: Double; T: Double; Flags: AcamSplineEvaluate): OleVariant; dispid 38;
    function IsPointTrimmed(S: Double; T: Double): WordBool; dispid 39;
    procedure Reverse; dispid 40;
    function Copy: ISurface; dispid 41;
    procedure SetToolSideAuto; dispid 42;
    property FacetsForShading: OleVariant dispid 43;
    property FacetsForMachining: OleVariant dispid 44;
    property McFacetsTolerance: Double dispid 45;
    function IntersectLine(X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; Z2: Double; 
                           out XP: Double; out YP: Double; out ZP: Double; out S: Double; 
                           out T: Double): WordBool; dispid 46;
    procedure GenerateFacets(Tolerance: Double; Type_: AcamFacetType); dispid 47;
    property CheckFoul: WordBool writeonly dispid 48;
    procedure MoveToDrawing(const NewDrawing: IDrawing); dispid 49;
    procedure TrimWithPath(const Path: IPath); dispid 50;
    procedure FinishTrimming; dispid 51;
    property Attribute[const Index: WideString]: OleVariant dispid 1003;
    function GetAttributeCount: Integer; dispid 1004;
    function GetAttributeName(Index: Integer): WideString; dispid 1005;
    procedure DeleteAttribute(const Index: WideString); dispid 1006;
    function SplinesFromEdges: ISplines; dispid 1007;
    procedure Extend(Distance: Double); dispid 1008;
    procedure UnTrim; dispid 1009;
    function Offset(Distance: Double): ISurface; dispid 1010;
    procedure Delete; dispid 1011;
    function GetClosestPoint(X: Double; Y: Double; Z: Double; out XP: Double; out YP: Double; 
                             out ZP: Double; out S: Double; out T: Double): WordBool; dispid 1012;
    property Group: Smallint dispid 1013;
    property Drawing: IDrawing readonly dispid 1014;
    property PreviousSelected: WordBool readonly dispid 1015;
    property FlagForEditableOp: Integer dispid 1016;
    function IsSame(const Surface2: ISurface): WordBool; dispid 1017;
    procedure SetEmpty(Val: WordBool); dispid 1018;
    property ShadingFacetsTolerance: Double readonly dispid 1019;
  end;

// *********************************************************************//
// Interface: ITrimBoundarys
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {38A200B2-562E-11D3-B59B-00C0DF227F4A}
// *********************************************************************//
  ITrimBoundarys = interface(IDispatch)
    ['{38A200B2-562E-11D3-B59B-00C0DF227F4A}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: Integer): ITrimBoundary; safecall;
    function Get_Count: Integer; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
  end;

// *********************************************************************//
// DispIntf:  ITrimBoundarysDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {38A200B2-562E-11D3-B59B-00C0DF227F4A}
// *********************************************************************//
  ITrimBoundarysDisp = dispinterface
    ['{38A200B2-562E-11D3-B59B-00C0DF227F4A}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: Integer): ITrimBoundary; dispid 0;
    property Count: Integer readonly dispid 1;
  end;

// *********************************************************************//
// Interface: ITrimBoundary
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {38A200B0-562E-11D3-B59B-00C0DF227F4A}
// *********************************************************************//
  ITrimBoundary = interface(IDispatch)
    ['{38A200B0-562E-11D3-B59B-00C0DF227F4A}']
    function Get_Paths: IPaths; safecall;
    function Get_Splines: ISplines; safecall;
    property Paths: IPaths read Get_Paths;
    property Splines: ISplines read Get_Splines;
  end;

// *********************************************************************//
// DispIntf:  ITrimBoundaryDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {38A200B0-562E-11D3-B59B-00C0DF227F4A}
// *********************************************************************//
  ITrimBoundaryDisp = dispinterface
    ['{38A200B0-562E-11D3-B59B-00C0DF227F4A}']
    property Paths: IPaths readonly dispid 1;
    property Splines: ISplines readonly dispid 2;
  end;

// *********************************************************************//
// Interface: IElement
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {A6185F82-45D5-11D2-9868-00104B4AF281}
// *********************************************************************//
  IElement = interface(IDispatch)
    ['{A6185F82-45D5-11D2-9868-00104B4AF281}']
    function Get_Radius: Double; safecall;
    function Get_CW: WordBool; safecall;
    procedure Set_CW(pVal: WordBool); safecall;
    function Get_IsArc: WordBool; safecall;
    function Get_IsLine: WordBool; safecall;
    function Get_Length: Double; safecall;
    function Get_StartXL: Double; safecall;
    procedure Set_StartXL(pVal: Double); safecall;
    function Get_StartYL: Double; safecall;
    procedure Set_StartYL(pVal: Double); safecall;
    function Get_EndXL: Double; safecall;
    procedure Set_EndXL(pVal: Double); safecall;
    function Get_EndYL: Double; safecall;
    procedure Set_EndYL(pVal: Double); safecall;
    function Get_StartXG: Double; safecall;
    procedure Set_StartXG(pVal: Double); safecall;
    function Get_StartYG: Double; safecall;
    procedure Set_StartYG(pVal: Double); safecall;
    function Get_StartZG: Double; safecall;
    procedure Set_StartZG(pVal: Double); safecall;
    function Get_EndXG: Double; safecall;
    procedure Set_EndXG(pVal: Double); safecall;
    function Get_EndYG: Double; safecall;
    procedure Set_EndYG(pVal: Double); safecall;
    function Get_EndZG: Double; safecall;
    procedure Set_EndZG(pVal: Double); safecall;
    function Get_CenterXL: Double; safecall;
    procedure Set_CenterXL(pVal: Double); safecall;
    function Get_CenterYL: Double; safecall;
    procedure Set_CenterYL(pVal: Double); safecall;
    function Get_CenterXG: Double; safecall;
    procedure Set_CenterXG(pVal: Double); safecall;
    function Get_CenterYG: Double; safecall;
    procedure Set_CenterYG(pVal: Double); safecall;
    function Get_CenterZG: Double; safecall;
    procedure Set_CenterZG(pVal: Double); safecall;
    function Get_IncludedAngle: Double; safecall;
    function GetNext: IElement; safecall;
    function Fillet(const Element2: IElement; Start1: WordBool; Start2: WordBool; Radius: Double): WordBool; safecall;
    function Chamfer(const Element2: IElement; Start1: WordBool; Start2: WordBool; Dist1: Double; 
                     Dist2: Double): WordBool; safecall;
    function AngleToElement(const Element2: IElement): Double; safecall;
    function Intersect(const Element2: IElement; out X1: Double; out Y1: Double; out X2: Double; 
                       out Y2: Double): Integer; safecall;
    function IntersectInfinite(const Element2: IElement; out X1: Double; out Y1: Double; 
                               out X2: Double; out Y2: Double): Integer; safecall;
    procedure PointAtFractL(Fraction: Double; out X: Double; out Y: Double; out Z: Double); safecall;
    procedure PointAtFractG(Fraction: Double; out X: Double; out Y: Double; out Z: Double); safecall;
    function GetPrevious: IElement; safecall;
    function IsSame(const Element2: IElement): WordBool; safecall;
    function Get_Is3D: WordBool; safecall;
    function Get_IsRapid: WordBool; safecall;
    function Get_LeadIn: WordBool; safecall;
    procedure Set_LeadIn(pVal: WordBool); safecall;
    function Get_LeadOut: WordBool; safecall;
    procedure Set_LeadOut(pVal: WordBool); safecall;
    function Get_Is5Axis: WordBool; safecall;
    function Get_StartToolVectorX: Single; safecall;
    function Get_StartToolVectorY: Single; safecall;
    function Get_StartToolVectorZ: Single; safecall;
    function Get_EndToolVectorX: Single; safecall;
    function Get_EndToolVectorY: Single; safecall;
    function Get_EndToolVectorZ: Single; safecall;
    function Get_Thread: WordBool; safecall;
    function Get_Slope: WordBool; safecall;
    function Get_StartZL: Double; safecall;
    function Get_EndZL: Double; safecall;
    function Get_Attribute(const Index: WideString): OleVariant; safecall;
    procedure Set_Attribute(const Index: WideString; pVal: OleVariant); safecall;
    function GetAttributeCount: Integer; safecall;
    function GetAttributeName(Index: Integer): WideString; safecall;
    function Get_Feed: Double; safecall;
    procedure Set_Feed(pVal: Double); safecall;
    function Get_LeadExtra: WordBool; safecall;
    procedure Set_LeadExtra(pVal: WordBool); safecall;
    procedure DeleteAttribute(const Index: WideString); safecall;
    function Get_IsRapidTag: WordBool; safecall;
    function Get_Name: WideString; safecall;
    function BreakAtPoint(X: Double; Y: Double): IElement; safecall;
    procedure Redraw(Type_: AcamDrawType); safecall;
    procedure SetStartToolVector(X: Single; Y: Single; Z: Single); safecall;
    procedure SetEndToolVector(X: Single; Y: Single; Z: Single); safecall;
    function FilletBubble(const Element2: IElement; Start1: WordBool; Start2: WordBool; 
                          Radius: Double): WordBool; safecall;
    function Get_SurfaceNormalX: Single; safecall;
    function Get_SurfaceNormalY: Single; safecall;
    function Get_SurfaceNormalZ: Single; safecall;
    function Get_ContactPointX: Single; safecall;
    function Get_ContactPointY: Single; safecall;
    function Get_ContactPointZ: Single; safecall;
    function Get_ContactPointValid: WordBool; safecall;
    procedure GetDirection(XP: Double; YP: Double; out XDir: Double; out YDir: Double; 
                           out ZDir: Double); safecall;
    procedure SetStartPoint(X: Double; Y: Double; Z: Double); safecall;
    procedure SetEndPoint(X: Double; Y: Double; Z: Double); safecall;
    function Get_SawAngle: Double; safecall;
    procedure Set_SawAngle(pVal: Double); safecall;
    function Delete: IPath; safecall;
    function Get_Path: IPath; safecall;
    function Get_Length2D: Double; safecall;
    function TestCoincident(const Path: IPath): WordBool; safecall;
    function Get_Selected: WordBool; safecall;
    procedure GetExtentXYG(out MinX: Double; out MinY: Double; out MaxX: Double; out MaxY: Double); safecall;
    function Get_StartSharpCorner: WordBool; safecall;
    procedure Set_StartSharpCorner(pVal: WordBool); safecall;
    function Get_EndSharpCorner: WordBool; safecall;
    procedure Set_EndSharpCorner(pVal: WordBool); safecall;
    function ReverseFillet(const Element2: IElement; Start1: WordBool; Start2: WordBool; 
                           Radius: Double): WordBool; safecall;
    function Get_StartToolVectorXG: Single; safecall;
    function Get_StartToolVectorYG: Single; safecall;
    function Get_StartToolVectorZG: Single; safecall;
    function Get_EndToolVectorXG: Single; safecall;
    function Get_EndToolVectorYG: Single; safecall;
    function Get_EndToolVectorZG: Single; safecall;
    function TBoneFillet(const Element2: IElement; Radius: Double): WordBool; safecall;
    property Radius: Double read Get_Radius;
    property CW: WordBool read Get_CW write Set_CW;
    property IsArc: WordBool read Get_IsArc;
    property IsLine: WordBool read Get_IsLine;
    property Length: Double read Get_Length;
    property StartXL: Double read Get_StartXL write Set_StartXL;
    property StartYL: Double read Get_StartYL write Set_StartYL;
    property EndXL: Double read Get_EndXL write Set_EndXL;
    property EndYL: Double read Get_EndYL write Set_EndYL;
    property StartXG: Double read Get_StartXG write Set_StartXG;
    property StartYG: Double read Get_StartYG write Set_StartYG;
    property StartZG: Double read Get_StartZG write Set_StartZG;
    property EndXG: Double read Get_EndXG write Set_EndXG;
    property EndYG: Double read Get_EndYG write Set_EndYG;
    property EndZG: Double read Get_EndZG write Set_EndZG;
    property CenterXL: Double read Get_CenterXL write Set_CenterXL;
    property CenterYL: Double read Get_CenterYL write Set_CenterYL;
    property CenterXG: Double read Get_CenterXG write Set_CenterXG;
    property CenterYG: Double read Get_CenterYG write Set_CenterYG;
    property CenterZG: Double read Get_CenterZG write Set_CenterZG;
    property IncludedAngle: Double read Get_IncludedAngle;
    property Is3D: WordBool read Get_Is3D;
    property IsRapid: WordBool read Get_IsRapid;
    property LeadIn: WordBool read Get_LeadIn write Set_LeadIn;
    property LeadOut: WordBool read Get_LeadOut write Set_LeadOut;
    property Is5Axis: WordBool read Get_Is5Axis;
    property StartToolVectorX: Single read Get_StartToolVectorX;
    property StartToolVectorY: Single read Get_StartToolVectorY;
    property StartToolVectorZ: Single read Get_StartToolVectorZ;
    property EndToolVectorX: Single read Get_EndToolVectorX;
    property EndToolVectorY: Single read Get_EndToolVectorY;
    property EndToolVectorZ: Single read Get_EndToolVectorZ;
    property Thread: WordBool read Get_Thread;
    property Slope: WordBool read Get_Slope;
    property StartZL: Double read Get_StartZL;
    property EndZL: Double read Get_EndZL;
    property Attribute[const Index: WideString]: OleVariant read Get_Attribute write Set_Attribute;
    property Feed: Double read Get_Feed write Set_Feed;
    property LeadExtra: WordBool read Get_LeadExtra write Set_LeadExtra;
    property IsRapidTag: WordBool read Get_IsRapidTag;
    property Name: WideString read Get_Name;
    property SurfaceNormalX: Single read Get_SurfaceNormalX;
    property SurfaceNormalY: Single read Get_SurfaceNormalY;
    property SurfaceNormalZ: Single read Get_SurfaceNormalZ;
    property ContactPointX: Single read Get_ContactPointX;
    property ContactPointY: Single read Get_ContactPointY;
    property ContactPointZ: Single read Get_ContactPointZ;
    property ContactPointValid: WordBool read Get_ContactPointValid;
    property SawAngle: Double read Get_SawAngle write Set_SawAngle;
    property Path: IPath read Get_Path;
    property Length2D: Double read Get_Length2D;
    property Selected: WordBool read Get_Selected;
    property StartSharpCorner: WordBool read Get_StartSharpCorner write Set_StartSharpCorner;
    property EndSharpCorner: WordBool read Get_EndSharpCorner write Set_EndSharpCorner;
    property StartToolVectorXG: Single read Get_StartToolVectorXG;
    property StartToolVectorYG: Single read Get_StartToolVectorYG;
    property StartToolVectorZG: Single read Get_StartToolVectorZG;
    property EndToolVectorXG: Single read Get_EndToolVectorXG;
    property EndToolVectorYG: Single read Get_EndToolVectorYG;
    property EndToolVectorZG: Single read Get_EndToolVectorZG;
  end;

// *********************************************************************//
// DispIntf:  IElementDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {A6185F82-45D5-11D2-9868-00104B4AF281}
// *********************************************************************//
  IElementDisp = dispinterface
    ['{A6185F82-45D5-11D2-9868-00104B4AF281}']
    property Radius: Double readonly dispid 1;
    property CW: WordBool dispid 2;
    property IsArc: WordBool readonly dispid 3;
    property IsLine: WordBool readonly dispid 4;
    property Length: Double readonly dispid 5;
    property StartXL: Double dispid 6;
    property StartYL: Double dispid 7;
    property EndXL: Double dispid 8;
    property EndYL: Double dispid 9;
    property StartXG: Double dispid 10;
    property StartYG: Double dispid 11;
    property StartZG: Double dispid 12;
    property EndXG: Double dispid 13;
    property EndYG: Double dispid 14;
    property EndZG: Double dispid 15;
    property CenterXL: Double dispid 16;
    property CenterYL: Double dispid 17;
    property CenterXG: Double dispid 18;
    property CenterYG: Double dispid 19;
    property CenterZG: Double dispid 20;
    property IncludedAngle: Double readonly dispid 21;
    function GetNext: IElement; dispid 22;
    function Fillet(const Element2: IElement; Start1: WordBool; Start2: WordBool; Radius: Double): WordBool; dispid 23;
    function Chamfer(const Element2: IElement; Start1: WordBool; Start2: WordBool; Dist1: Double; 
                     Dist2: Double): WordBool; dispid 24;
    function AngleToElement(const Element2: IElement): Double; dispid 25;
    function Intersect(const Element2: IElement; out X1: Double; out Y1: Double; out X2: Double; 
                       out Y2: Double): Integer; dispid 26;
    function IntersectInfinite(const Element2: IElement; out X1: Double; out Y1: Double; 
                               out X2: Double; out Y2: Double): Integer; dispid 27;
    procedure PointAtFractL(Fraction: Double; out X: Double; out Y: Double; out Z: Double); dispid 28;
    procedure PointAtFractG(Fraction: Double; out X: Double; out Y: Double; out Z: Double); dispid 29;
    function GetPrevious: IElement; dispid 30;
    function IsSame(const Element2: IElement): WordBool; dispid 31;
    property Is3D: WordBool readonly dispid 1000;
    property IsRapid: WordBool readonly dispid 1001;
    property LeadIn: WordBool dispid 1002;
    property LeadOut: WordBool dispid 1003;
    property Is5Axis: WordBool readonly dispid 1004;
    property StartToolVectorX: Single readonly dispid 1005;
    property StartToolVectorY: Single readonly dispid 1006;
    property StartToolVectorZ: Single readonly dispid 1007;
    property EndToolVectorX: Single readonly dispid 1008;
    property EndToolVectorY: Single readonly dispid 1009;
    property EndToolVectorZ: Single readonly dispid 1010;
    property Thread: WordBool readonly dispid 1011;
    property Slope: WordBool readonly dispid 1012;
    property StartZL: Double readonly dispid 1013;
    property EndZL: Double readonly dispid 1014;
    property Attribute[const Index: WideString]: OleVariant dispid 1015;
    function GetAttributeCount: Integer; dispid 1016;
    function GetAttributeName(Index: Integer): WideString; dispid 1017;
    property Feed: Double dispid 1018;
    property LeadExtra: WordBool dispid 1019;
    procedure DeleteAttribute(const Index: WideString); dispid 1020;
    property IsRapidTag: WordBool readonly dispid 1021;
    property Name: WideString readonly dispid 1022;
    function BreakAtPoint(X: Double; Y: Double): IElement; dispid 1023;
    procedure Redraw(Type_: AcamDrawType); dispid 1024;
    procedure SetStartToolVector(X: Single; Y: Single; Z: Single); dispid 1025;
    procedure SetEndToolVector(X: Single; Y: Single; Z: Single); dispid 1026;
    function FilletBubble(const Element2: IElement; Start1: WordBool; Start2: WordBool; 
                          Radius: Double): WordBool; dispid 1027;
    property SurfaceNormalX: Single readonly dispid 1028;
    property SurfaceNormalY: Single readonly dispid 1029;
    property SurfaceNormalZ: Single readonly dispid 1030;
    property ContactPointX: Single readonly dispid 1031;
    property ContactPointY: Single readonly dispid 1032;
    property ContactPointZ: Single readonly dispid 1033;
    property ContactPointValid: WordBool readonly dispid 1034;
    procedure GetDirection(XP: Double; YP: Double; out XDir: Double; out YDir: Double; 
                           out ZDir: Double); dispid 1035;
    procedure SetStartPoint(X: Double; Y: Double; Z: Double); dispid 1036;
    procedure SetEndPoint(X: Double; Y: Double; Z: Double); dispid 1037;
    property SawAngle: Double dispid 1038;
    function Delete: IPath; dispid 1039;
    property Path: IPath readonly dispid 1040;
    property Length2D: Double readonly dispid 1041;
    function TestCoincident(const Path: IPath): WordBool; dispid 1042;
    property Selected: WordBool readonly dispid 1043;
    procedure GetExtentXYG(out MinX: Double; out MinY: Double; out MaxX: Double; out MaxY: Double); dispid 1044;
    property StartSharpCorner: WordBool dispid 1045;
    property EndSharpCorner: WordBool dispid 1046;
    function ReverseFillet(const Element2: IElement; Start1: WordBool; Start2: WordBool; 
                           Radius: Double): WordBool; dispid 1047;
    property StartToolVectorXG: Single readonly dispid 1048;
    property StartToolVectorYG: Single readonly dispid 1049;
    property StartToolVectorZG: Single readonly dispid 1050;
    property EndToolVectorXG: Single readonly dispid 1051;
    property EndToolVectorYG: Single readonly dispid 1052;
    property EndToolVectorZG: Single readonly dispid 1053;
    function TBoneFillet(const Element2: IElement; Radius: Double): WordBool; dispid 1054;
  end;

// *********************************************************************//
// Interface: ICircleProperties
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {51B9AE22-4825-11D2-9870-00104B4AF281}
// *********************************************************************//
  ICircleProperties = interface(IDispatch)
    ['{51B9AE22-4825-11D2-9870-00104B4AF281}']
    function Get_Diameter: Double; safecall;
    function Get_Radius: Double; safecall;
    function Get_CenterXL: Double; safecall;
    function Get_CenterYL: Double; safecall;
    function Get_CenterXG: Double; safecall;
    function Get_CenterYG: Double; safecall;
    function Get_CenterZG: Double; safecall;
    property Diameter: Double read Get_Diameter;
    property Radius: Double read Get_Radius;
    property CenterXL: Double read Get_CenterXL;
    property CenterYL: Double read Get_CenterYL;
    property CenterXG: Double read Get_CenterXG;
    property CenterYG: Double read Get_CenterYG;
    property CenterZG: Double read Get_CenterZG;
  end;

// *********************************************************************//
// DispIntf:  ICirclePropertiesDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {51B9AE22-4825-11D2-9870-00104B4AF281}
// *********************************************************************//
  ICirclePropertiesDisp = dispinterface
    ['{51B9AE22-4825-11D2-9870-00104B4AF281}']
    property Diameter: Double readonly dispid 1;
    property Radius: Double readonly dispid 2;
    property CenterXL: Double readonly dispid 3;
    property CenterYL: Double readonly dispid 4;
    property CenterXG: Double readonly dispid 5;
    property CenterYG: Double readonly dispid 6;
    property CenterZG: Double readonly dispid 7;
  end;

// *********************************************************************//
// Interface: IMillTool
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {CBA3E9D4-4A22-11D2-9874-00104B4AF281}
// *********************************************************************//
  IMillTool = interface(IDispatch)
    ['{CBA3E9D4-4A22-11D2-9874-00104B4AF281}']
    function Get_type_: AcamToolType; safecall;
    procedure Set_type_(pVal: AcamToolType); safecall;
    function Get_Number: Integer; safecall;
    procedure Set_Number(pVal: Integer); safecall;
    function Get_Diameter: Single; safecall;
    procedure Set_Diameter(pVal: Single); safecall;
    function Get_Length: Single; safecall;
    procedure Set_Length(pVal: Single); safecall;
    function Get_CornerRadius: Single; safecall;
    procedure Set_CornerRadius(pVal: Single); safecall;
    function Get_Units: Smallint; safecall;
    procedure Set_Units(pVal: Smallint); safecall;
    function Get_Rotation: Smallint; safecall;
    procedure Set_Rotation(pVal: Smallint); safecall;
    function Get_NumberOfTeeth: Integer; safecall;
    procedure Set_NumberOfTeeth(pVal: Integer); safecall;
    function Get_Name: WideString; safecall;
    procedure Set_Name(const pVal: WideString); safecall;
    function Get_FeedPerTooth: Single; safecall;
    procedure Set_FeedPerTooth(pVal: Single); safecall;
    function Get_FixedFeed: Single; safecall;
    procedure Set_FixedFeed(pVal: Single); safecall;
    function Get_FixedSpeed: Single; safecall;
    procedure Set_FixedSpeed(pVal: Single); safecall;
    function Get_FileName: WideString; safecall;
    function Get_Note: WideString; safecall;
    procedure Set_Note(const pVal: WideString); safecall;
    function Get_ConeAngle: Single; safecall;
    procedure Set_ConeAngle(pVal: Single); safecall;
    function Get_Pitch: Single; safecall;
    procedure Set_Pitch(pVal: Single); safecall;
    procedure Select; safecall;
    procedure SetGeometry(const Path: IPath); safecall;
    procedure SaveAs(const FileName: WideString); safecall;
    function UserConfirm: WordBool; safecall;
    function GetGeometry: IPath; safecall;
    function Get_TPD(i: Smallint): WideString; safecall;
    procedure Set_TPD(i: Smallint; const pVal: WideString); safecall;
    function Get_SpeedType: AcamLatheSpeed; safecall;
    procedure Set_SpeedType(pVal: AcamLatheSpeed); safecall;
    function Get_FeedType: AcamLatheFeed; safecall;
    procedure Set_FeedType(pVal: AcamLatheFeed); safecall;
    function Get_MaxSpindleSpeed: Single; safecall;
    procedure Set_MaxSpindleSpeed(pVal: Single); safecall;
    function IsSame(const Tool2: IMillTool): WordBool; safecall;
    procedure SetGeometryLineCircle(const Geometry: IPath; const Line: IPath; const Circle: IPath); safecall;
    function Get_FixedFeedAndSpeed: WordBool; safecall;
    procedure Set_FixedFeedAndSpeed(pVal: WordBool); safecall;
    function Get_OffsetNumber: Integer; safecall;
    procedure Set_OffsetNumber(pVal: Integer); safecall;
    procedure SetHolderGeometry(const Paths: IPaths); safecall;
    function GetHolderGeometry: IPaths; safecall;
    function GetProfile: IPath; safecall;
    function GetHolderProfile: IPaths; safecall;
    procedure SetTurningToolGeometry(const Paths: IPaths); safecall;
    function GetTurningToolGeometry: IPaths; safecall;
    function Get_Attribute(const Index: WideString): OleVariant; safecall;
    procedure Set_Attribute(const Index: WideString; pVal: OleVariant); safecall;
    function Get_TurnProgrammingPoints: ITurnProgrammingPoints; safecall;
    procedure SetTurnProgrammingPoint(i: Smallint); safecall;
    function GetAttributeCount: Integer; safecall;
    function GetAttributeName(Index: Integer): WideString; safecall;
    function Get_Turret: AcamLatheTurret; safecall;
    function Get_Station: AcamLatheStation; safecall;
    procedure SetCurrentTool; safecall;
    procedure DeleteAttribute(const Index: WideString); safecall;
    procedure DefineTurnProgrammingPoint(i: Smallint; PositionX: Single; PositionY: Single; 
                                         RakeAngle: Single; TNV: Integer; OffsetNumber: Integer; 
                                         TipRadius: Single); safecall;
    function Get_FeedPerRevX: Single; safecall;
    procedure Set_FeedPerRevX(pVal: Single); safecall;
    function Get_FeedPerRevXZ: Single; safecall;
    procedure Set_FeedPerRevXZ(pVal: Single); safecall;
    function Get_FeedPerRevZ: Single; safecall;
    procedure Set_FeedPerRevZ(pVal: Single); safecall;
    function Get_TurretOffsetX: Single; safecall;
    procedure Set_TurretOffsetX(pVal: Single); safecall;
    function Get_TurretOffsetZ: Single; safecall;
    procedure Set_TurretOffsetZ(pVal: Single); safecall;
    function Get_DiameterAndLengthSet: WordBool; safecall;
    function Get_DiameterLineStartX: Double; safecall;
    function Get_DiameterLineStartY: Double; safecall;
    function Get_DiameterLineEndX: Double; safecall;
    function Get_DiameterLineEndY: Double; safecall;
    function Get_ZCircleCenterX: Double; safecall;
    function Get_ZCircleCenterY: Double; safecall;
    function Get_ZCircleRadius: Single; safecall;
    function Get_ShankDiameter: Single; safecall;
    procedure Set_ShankDiameter(pVal: Single); safecall;
    function Get_FixedDownFeed: Single; safecall;
    procedure Set_FixedDownFeed(pVal: Single); safecall;
    function Get_ColorRGB: OLE_COLOR; safecall;
    procedure Set_ColorRGB(pVal: OLE_COLOR); safecall;
    function Get_CurrentTurnProgrammingPoint: ITurnProgrammingPoint; safecall;
    function GetDiskGuardGeometry: IPaths; safecall;
    procedure SetDiskGuardGeometry(const Paths: IPaths); safecall;
    function Get_MaximumDepth: Single; safecall;
    procedure Set_MaximumDepth(pVal: Single); safecall;
    function Get_DiskGuardTopZ: Single; safecall;
    procedure Set_DiskGuardTopZ(pVal: Single); safecall;
    function Get_DiskGuardBottomZ: Single; safecall;
    procedure Set_DiskGuardBottomZ(pVal: Single); safecall;
    function Get_DiskMinRadius: Single; safecall;
    procedure Set_DiskMinRadius(pVal: Single); safecall;
    function Get_DepthOfCut: Single; safecall;
    procedure Set_DepthOfCut(pVal: Single); safecall;
    function Get_Taper: WordBool; safecall;
    procedure Set_Taper(pVal: WordBool); safecall;
    function Get_TaperFrustumLength: Single; safecall;
    procedure Set_TaperFrustumLength(pVal: Single); safecall;
    function Get_TaperAngle: Single; safecall;
    procedure Set_TaperAngle(pVal: Single); safecall;
    function Get_TaperHalfLength: Single; safecall;
    function Get_TaperEndDia: Single; safecall;
    procedure Set_TaperEndDia(pVal: Single); safecall;
    function Get_InsertWidth: Single; safecall;
    procedure Set_InsertWidth(pVal: Single); safecall;
    function Get_HolderWidth: Single; safecall;
    procedure Set_HolderWidth(pVal: Single); safecall;
    procedure SelectInLatheTurret(Turret: AcamLatheTurret; Station: AcamLatheStation); safecall;
    function Get_ToolTipToGaugeLine: Single; safecall;
    procedure Set_ToolTipToGaugeLine(pVal: Single); safecall;
    function Get_Coolant: AcamCoolant; safecall;
    procedure Set_Coolant(pVal: AcamCoolant); safecall;
    procedure SavePreviewImage(const FileName: WideString; IncludeHolder: WordBool; 
                               ImageType: AcamPreviewImageType; Width: Integer; Height: Integer; 
                               BackgroundColour: OLE_COLOR; Quality: Integer); safecall;
    function GetAPTTool: IAPTTool; safecall;
    function GetHolderProfileEx(Flags: Integer): IPaths; safecall;
    function ShowDialogBox: WordBool; safecall;
    function GetSolidGeometry: IDrawing; safecall;
    function Get_TurretContainingThisTool: IToolTurret; safecall;
    function Get_TurretLocationOffsetX: Single; safecall;
    procedure Set_TurretLocationOffsetX(pVal: Single); safecall;
    function Get_TurretLocationOffsetZ: Single; safecall;
    procedure Set_TurretLocationOffsetZ(pVal: Single); safecall;
    function Get_TurretRefPointX: Double; safecall;
    function Get_TurretRefPointY: Double; safecall;
    function Get_TurretRefPointZ: Double; safecall;
    function Get_TurretOrientation: Integer; safecall;
    function GetOriginalTurningToolGeometry: IPath; safecall;
    function Get_SolidGeoShiftX: Single; safecall;
    function Get_SolidGeoShiftY: Single; safecall;
    function Get_SolidGeoShiftZ: Single; safecall;
    function GetHolderSolidGeometry: IDrawing; safecall;
    procedure GetToolTipToGaugeShift(out X: Double; out Y: Double; out Z: Double); safecall;
    function Get_MultiDrillUnitForThisTool: IMultiDrillUnit; safecall;
    procedure SetSolidGeometry(const Drawing: IDrawing); safecall;
    procedure SetHolderFromLibrary(const FileName: WideString); safecall;
    procedure SetHolderSolidGeometry(const Drawing: IDrawing); safecall;
    function GenerateSolidHolderSpunOutline(Tolerance: Double): IPath; safecall;
    function GenerateSolidHolderSpunOutlineWithScaleFactor(ScaleFactor: Double): IPath; safecall;
    function GenerateSolidHolderSpunOutlineUsingSectionMethod(ScaleFactor: Double; 
                                                              NumberOfSections: SYSINT): IPath; safecall;
    procedure SaveAsSTL(const FileName: WideString; Tolerance: Double; Flags: AcamSaveToolAsSTLFlags); safecall;
    function GetDiskGuardSolidGeometry: IDrawing; safecall;
    procedure SetDiskGuardSolidGeometry(const Drawing: IDrawing); safecall;
    function SaveAdvancedHolderGeoToSTLs(const FileName: WideString; Tolerance: Double; 
                                         Flags: Integer; ShiftX: Double; ShiftY: Double; 
                                         ShiftZ: Double): WideString; safecall;
    function GetSimulationProfile: IPath; safecall;
    function Get_AbrasiveFlowRate: Double; safecall;
    procedure Set_AbrasiveFlowRate(pVal: Double); safecall;
    function Get_StandOffDistance: Double; safecall;
    procedure Set_StandOffDistance(pVal: Double); safecall;
    function Get_SimulationToolStationNum: Integer; safecall;
    procedure Set_SimulationToolStationNum(pVal: Integer); safecall;
    property type_: AcamToolType read Get_type_ write Set_type_;
    property Number: Integer read Get_Number write Set_Number;
    property Diameter: Single read Get_Diameter write Set_Diameter;
    property Length: Single read Get_Length write Set_Length;
    property CornerRadius: Single read Get_CornerRadius write Set_CornerRadius;
    property Units: Smallint read Get_Units write Set_Units;
    property Rotation: Smallint read Get_Rotation write Set_Rotation;
    property NumberOfTeeth: Integer read Get_NumberOfTeeth write Set_NumberOfTeeth;
    property Name: WideString read Get_Name write Set_Name;
    property FeedPerTooth: Single read Get_FeedPerTooth write Set_FeedPerTooth;
    property FixedFeed: Single read Get_FixedFeed write Set_FixedFeed;
    property FixedSpeed: Single read Get_FixedSpeed write Set_FixedSpeed;
    property FileName: WideString read Get_FileName;
    property Note: WideString read Get_Note write Set_Note;
    property ConeAngle: Single read Get_ConeAngle write Set_ConeAngle;
    property Pitch: Single read Get_Pitch write Set_Pitch;
    property TPD[i: Smallint]: WideString read Get_TPD write Set_TPD;
    property SpeedType: AcamLatheSpeed read Get_SpeedType write Set_SpeedType;
    property FeedType: AcamLatheFeed read Get_FeedType write Set_FeedType;
    property MaxSpindleSpeed: Single read Get_MaxSpindleSpeed write Set_MaxSpindleSpeed;
    property FixedFeedAndSpeed: WordBool read Get_FixedFeedAndSpeed write Set_FixedFeedAndSpeed;
    property OffsetNumber: Integer read Get_OffsetNumber write Set_OffsetNumber;
    property Attribute[const Index: WideString]: OleVariant read Get_Attribute write Set_Attribute;
    property TurnProgrammingPoints: ITurnProgrammingPoints read Get_TurnProgrammingPoints;
    property Turret: AcamLatheTurret read Get_Turret;
    property Station: AcamLatheStation read Get_Station;
    property FeedPerRevX: Single read Get_FeedPerRevX write Set_FeedPerRevX;
    property FeedPerRevXZ: Single read Get_FeedPerRevXZ write Set_FeedPerRevXZ;
    property FeedPerRevZ: Single read Get_FeedPerRevZ write Set_FeedPerRevZ;
    property TurretOffsetX: Single read Get_TurretOffsetX write Set_TurretOffsetX;
    property TurretOffsetZ: Single read Get_TurretOffsetZ write Set_TurretOffsetZ;
    property DiameterAndLengthSet: WordBool read Get_DiameterAndLengthSet;
    property DiameterLineStartX: Double read Get_DiameterLineStartX;
    property DiameterLineStartY: Double read Get_DiameterLineStartY;
    property DiameterLineEndX: Double read Get_DiameterLineEndX;
    property DiameterLineEndY: Double read Get_DiameterLineEndY;
    property ZCircleCenterX: Double read Get_ZCircleCenterX;
    property ZCircleCenterY: Double read Get_ZCircleCenterY;
    property ZCircleRadius: Single read Get_ZCircleRadius;
    property ShankDiameter: Single read Get_ShankDiameter write Set_ShankDiameter;
    property FixedDownFeed: Single read Get_FixedDownFeed write Set_FixedDownFeed;
    property ColorRGB: OLE_COLOR read Get_ColorRGB write Set_ColorRGB;
    property CurrentTurnProgrammingPoint: ITurnProgrammingPoint read Get_CurrentTurnProgrammingPoint;
    property MaximumDepth: Single read Get_MaximumDepth write Set_MaximumDepth;
    property DiskGuardTopZ: Single read Get_DiskGuardTopZ write Set_DiskGuardTopZ;
    property DiskGuardBottomZ: Single read Get_DiskGuardBottomZ write Set_DiskGuardBottomZ;
    property DiskMinRadius: Single read Get_DiskMinRadius write Set_DiskMinRadius;
    property DepthOfCut: Single read Get_DepthOfCut write Set_DepthOfCut;
    property Taper: WordBool read Get_Taper write Set_Taper;
    property TaperFrustumLength: Single read Get_TaperFrustumLength write Set_TaperFrustumLength;
    property TaperAngle: Single read Get_TaperAngle write Set_TaperAngle;
    property TaperHalfLength: Single read Get_TaperHalfLength;
    property TaperEndDia: Single read Get_TaperEndDia write Set_TaperEndDia;
    property InsertWidth: Single read Get_InsertWidth write Set_InsertWidth;
    property HolderWidth: Single read Get_HolderWidth write Set_HolderWidth;
    property ToolTipToGaugeLine: Single read Get_ToolTipToGaugeLine write Set_ToolTipToGaugeLine;
    property Coolant: AcamCoolant read Get_Coolant write Set_Coolant;
    property TurretContainingThisTool: IToolTurret read Get_TurretContainingThisTool;
    property TurretLocationOffsetX: Single read Get_TurretLocationOffsetX write Set_TurretLocationOffsetX;
    property TurretLocationOffsetZ: Single read Get_TurretLocationOffsetZ write Set_TurretLocationOffsetZ;
    property TurretRefPointX: Double read Get_TurretRefPointX;
    property TurretRefPointY: Double read Get_TurretRefPointY;
    property TurretRefPointZ: Double read Get_TurretRefPointZ;
    property TurretOrientation: Integer read Get_TurretOrientation;
    property SolidGeoShiftX: Single read Get_SolidGeoShiftX;
    property SolidGeoShiftY: Single read Get_SolidGeoShiftY;
    property SolidGeoShiftZ: Single read Get_SolidGeoShiftZ;
    property MultiDrillUnitForThisTool: IMultiDrillUnit read Get_MultiDrillUnitForThisTool;
    property AbrasiveFlowRate: Double read Get_AbrasiveFlowRate write Set_AbrasiveFlowRate;
    property StandOffDistance: Double read Get_StandOffDistance write Set_StandOffDistance;
    property SimulationToolStationNum: Integer read Get_SimulationToolStationNum write Set_SimulationToolStationNum;
  end;

// *********************************************************************//
// DispIntf:  IMillToolDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {CBA3E9D4-4A22-11D2-9874-00104B4AF281}
// *********************************************************************//
  IMillToolDisp = dispinterface
    ['{CBA3E9D4-4A22-11D2-9874-00104B4AF281}']
    property type_: AcamToolType dispid 1;
    property Number: Integer dispid 2;
    property Diameter: Single dispid 3;
    property Length: Single dispid 4;
    property CornerRadius: Single dispid 5;
    property Units: Smallint dispid 6;
    property Rotation: Smallint dispid 7;
    property NumberOfTeeth: Integer dispid 8;
    property Name: WideString dispid 9;
    property FeedPerTooth: Single dispid 10;
    property FixedFeed: Single dispid 11;
    property FixedSpeed: Single dispid 12;
    property FileName: WideString readonly dispid 13;
    property Note: WideString dispid 14;
    property ConeAngle: Single dispid 15;
    property Pitch: Single dispid 16;
    procedure Select; dispid 17;
    procedure SetGeometry(const Path: IPath); dispid 18;
    procedure SaveAs(const FileName: WideString); dispid 19;
    function UserConfirm: WordBool; dispid 20;
    function GetGeometry: IPath; dispid 21;
    property TPD[i: Smallint]: WideString dispid 22;
    property SpeedType: AcamLatheSpeed dispid 23;
    property FeedType: AcamLatheFeed dispid 24;
    property MaxSpindleSpeed: Single dispid 25;
    function IsSame(const Tool2: IMillTool): WordBool; dispid 26;
    procedure SetGeometryLineCircle(const Geometry: IPath; const Line: IPath; const Circle: IPath); dispid 27;
    property FixedFeedAndSpeed: WordBool dispid 28;
    property OffsetNumber: Integer dispid 29;
    procedure SetHolderGeometry(const Paths: IPaths); dispid 30;
    function GetHolderGeometry: IPaths; dispid 31;
    function GetProfile: IPath; dispid 32;
    function GetHolderProfile: IPaths; dispid 33;
    procedure SetTurningToolGeometry(const Paths: IPaths); dispid 34;
    function GetTurningToolGeometry: IPaths; dispid 35;
    property Attribute[const Index: WideString]: OleVariant dispid 36;
    property TurnProgrammingPoints: ITurnProgrammingPoints readonly dispid 37;
    procedure SetTurnProgrammingPoint(i: Smallint); dispid 38;
    function GetAttributeCount: Integer; dispid 39;
    function GetAttributeName(Index: Integer): WideString; dispid 40;
    property Turret: AcamLatheTurret readonly dispid 41;
    property Station: AcamLatheStation readonly dispid 42;
    procedure SetCurrentTool; dispid 43;
    procedure DeleteAttribute(const Index: WideString); dispid 44;
    procedure DefineTurnProgrammingPoint(i: Smallint; PositionX: Single; PositionY: Single; 
                                         RakeAngle: Single; TNV: Integer; OffsetNumber: Integer; 
                                         TipRadius: Single); dispid 45;
    property FeedPerRevX: Single dispid 46;
    property FeedPerRevXZ: Single dispid 47;
    property FeedPerRevZ: Single dispid 48;
    property TurretOffsetX: Single dispid 49;
    property TurretOffsetZ: Single dispid 50;
    property DiameterAndLengthSet: WordBool readonly dispid 51;
    property DiameterLineStartX: Double readonly dispid 52;
    property DiameterLineStartY: Double readonly dispid 53;
    property DiameterLineEndX: Double readonly dispid 54;
    property DiameterLineEndY: Double readonly dispid 55;
    property ZCircleCenterX: Double readonly dispid 56;
    property ZCircleCenterY: Double readonly dispid 57;
    property ZCircleRadius: Single readonly dispid 58;
    property ShankDiameter: Single dispid 59;
    property FixedDownFeed: Single dispid 60;
    property ColorRGB: OLE_COLOR dispid 61;
    property CurrentTurnProgrammingPoint: ITurnProgrammingPoint readonly dispid 62;
    function GetDiskGuardGeometry: IPaths; dispid 63;
    procedure SetDiskGuardGeometry(const Paths: IPaths); dispid 64;
    property MaximumDepth: Single dispid 65;
    property DiskGuardTopZ: Single dispid 66;
    property DiskGuardBottomZ: Single dispid 67;
    property DiskMinRadius: Single dispid 68;
    property DepthOfCut: Single dispid 69;
    property Taper: WordBool dispid 70;
    property TaperFrustumLength: Single dispid 71;
    property TaperAngle: Single dispid 72;
    property TaperHalfLength: Single readonly dispid 73;
    property TaperEndDia: Single dispid 74;
    property InsertWidth: Single dispid 75;
    property HolderWidth: Single dispid 76;
    procedure SelectInLatheTurret(Turret: AcamLatheTurret; Station: AcamLatheStation); dispid 77;
    property ToolTipToGaugeLine: Single dispid 78;
    property Coolant: AcamCoolant dispid 79;
    procedure SavePreviewImage(const FileName: WideString; IncludeHolder: WordBool; 
                               ImageType: AcamPreviewImageType; Width: Integer; Height: Integer; 
                               BackgroundColour: OLE_COLOR; Quality: Integer); dispid 80;
    function GetAPTTool: IAPTTool; dispid 81;
    function GetHolderProfileEx(Flags: Integer): IPaths; dispid 82;
    function ShowDialogBox: WordBool; dispid 83;
    function GetSolidGeometry: IDrawing; dispid 84;
    property TurretContainingThisTool: IToolTurret readonly dispid 85;
    property TurretLocationOffsetX: Single dispid 86;
    property TurretLocationOffsetZ: Single dispid 87;
    property TurretRefPointX: Double readonly dispid 88;
    property TurretRefPointY: Double readonly dispid 89;
    property TurretRefPointZ: Double readonly dispid 90;
    property TurretOrientation: Integer readonly dispid 91;
    function GetOriginalTurningToolGeometry: IPath; dispid 92;
    property SolidGeoShiftX: Single readonly dispid 93;
    property SolidGeoShiftY: Single readonly dispid 94;
    property SolidGeoShiftZ: Single readonly dispid 95;
    function GetHolderSolidGeometry: IDrawing; dispid 96;
    procedure GetToolTipToGaugeShift(out X: Double; out Y: Double; out Z: Double); dispid 97;
    property MultiDrillUnitForThisTool: IMultiDrillUnit readonly dispid 98;
    procedure SetSolidGeometry(const Drawing: IDrawing); dispid 99;
    procedure SetHolderFromLibrary(const FileName: WideString); dispid 100;
    procedure SetHolderSolidGeometry(const Drawing: IDrawing); dispid 101;
    function GenerateSolidHolderSpunOutline(Tolerance: Double): IPath; dispid 102;
    function GenerateSolidHolderSpunOutlineWithScaleFactor(ScaleFactor: Double): IPath; dispid 103;
    function GenerateSolidHolderSpunOutlineUsingSectionMethod(ScaleFactor: Double; 
                                                              NumberOfSections: SYSINT): IPath; dispid 104;
    procedure SaveAsSTL(const FileName: WideString; Tolerance: Double; Flags: AcamSaveToolAsSTLFlags); dispid 105;
    function GetDiskGuardSolidGeometry: IDrawing; dispid 106;
    procedure SetDiskGuardSolidGeometry(const Drawing: IDrawing); dispid 107;
    function SaveAdvancedHolderGeoToSTLs(const FileName: WideString; Tolerance: Double; 
                                         Flags: Integer; ShiftX: Double; ShiftY: Double; 
                                         ShiftZ: Double): WideString; dispid 108;
    function GetSimulationProfile: IPath; dispid 109;
    property AbrasiveFlowRate: Double dispid 110;
    property StandOffDistance: Double dispid 111;
    property SimulationToolStationNum: Integer dispid 112;
  end;

// *********************************************************************//
// Interface: ITurnProgrammingPoints
// Flags:     (5056) Dual NonExtensible OleAutomation Restricted Dispatchable
// GUID:      {3B7E7C90-CECD-11D4-B796-00C0DF227F4A}
// *********************************************************************//
  ITurnProgrammingPoints = interface(IDispatch)
    ['{3B7E7C90-CECD-11D4-B796-00C0DF227F4A}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: Integer): ITurnProgrammingPoint; safecall;
    function Get_Count: Integer; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
  end;

// *********************************************************************//
// DispIntf:  ITurnProgrammingPointsDisp
// Flags:     (5056) Dual NonExtensible OleAutomation Restricted Dispatchable
// GUID:      {3B7E7C90-CECD-11D4-B796-00C0DF227F4A}
// *********************************************************************//
  ITurnProgrammingPointsDisp = dispinterface
    ['{3B7E7C90-CECD-11D4-B796-00C0DF227F4A}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: Integer): ITurnProgrammingPoint; dispid 0;
    property Count: Integer readonly dispid 1;
  end;

// *********************************************************************//
// Interface: ITurnProgrammingPoint
// Flags:     (5056) Dual NonExtensible OleAutomation Restricted Dispatchable
// GUID:      {8045F7E0-CE01-11D4-B794-00C0DF227F4A}
// *********************************************************************//
  ITurnProgrammingPoint = interface(IDispatch)
    ['{8045F7E0-CE01-11D4-B794-00C0DF227F4A}']
    function Get_PositionX: Single; safecall;
    function Get_PositionY: Single; safecall;
    function Get_TipX: Single; safecall;
    function Get_TipY: Single; safecall;
    function Get_RakeAngle: Single; safecall;
    function Get_TNV: Integer; safecall;
    function Get_OffsetNumber: Integer; safecall;
    function Get_TipRadius: Single; safecall;
    property PositionX: Single read Get_PositionX;
    property PositionY: Single read Get_PositionY;
    property TipX: Single read Get_TipX;
    property TipY: Single read Get_TipY;
    property RakeAngle: Single read Get_RakeAngle;
    property TNV: Integer read Get_TNV;
    property OffsetNumber: Integer read Get_OffsetNumber;
    property TipRadius: Single read Get_TipRadius;
  end;

// *********************************************************************//
// DispIntf:  ITurnProgrammingPointDisp
// Flags:     (5056) Dual NonExtensible OleAutomation Restricted Dispatchable
// GUID:      {8045F7E0-CE01-11D4-B794-00C0DF227F4A}
// *********************************************************************//
  ITurnProgrammingPointDisp = dispinterface
    ['{8045F7E0-CE01-11D4-B794-00C0DF227F4A}']
    property PositionX: Single readonly dispid 1;
    property PositionY: Single readonly dispid 2;
    property TipX: Single readonly dispid 3;
    property TipY: Single readonly dispid 4;
    property RakeAngle: Single readonly dispid 5;
    property TNV: Integer readonly dispid 6;
    property OffsetNumber: Integer readonly dispid 7;
    property TipRadius: Single readonly dispid 8;
  end;

// *********************************************************************//
// Interface: IAPTTool
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {A23A4D4D-DAD5-48E5-8BDD-9872F45C770F}
// *********************************************************************//
  IAPTTool = interface(IDispatch)
    ['{A23A4D4D-DAD5-48E5-8BDD-9872F45C770F}']
    function Get_A: Double; safecall;
    function Get_B: Double; safecall;
    function Get_D: Double; safecall;
    function Get_E: Double; safecall;
    function Get_F: Double; safecall;
    function Get_H: Double; safecall;
    function Get_R: Double; safecall;
    property A: Double read Get_A;
    property B: Double read Get_B;
    property D: Double read Get_D;
    property E: Double read Get_E;
    property F: Double read Get_F;
    property H: Double read Get_H;
    property R: Double read Get_R;
  end;

// *********************************************************************//
// DispIntf:  IAPTToolDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {A23A4D4D-DAD5-48E5-8BDD-9872F45C770F}
// *********************************************************************//
  IAPTToolDisp = dispinterface
    ['{A23A4D4D-DAD5-48E5-8BDD-9872F45C770F}']
    property A: Double readonly dispid 1;
    property B: Double readonly dispid 2;
    property D: Double readonly dispid 3;
    property E: Double readonly dispid 4;
    property F: Double readonly dispid 5;
    property H: Double readonly dispid 6;
    property R: Double readonly dispid 7;
  end;

// *********************************************************************//
// Interface: IToolTurret
// Flags:     (5056) Dual NonExtensible OleAutomation Restricted Dispatchable
// GUID:      {9A69AF21-63F1-434D-A474-9BAB9236DC4D}
// *********************************************************************//
  IToolTurret = interface(IDispatch)
    ['{9A69AF21-63F1-434D-A474-9BAB9236DC4D}']
    function Get_Name: WideString; safecall;
    function Get_type_: AcamTurretType; safecall;
    function Get_Axis: AcamTurretAxis; safecall;
    function Get_HomeX: Double; safecall;
    function Get_HomeY: Double; safecall;
    function Get_HomeZ: Double; safecall;
    function Get_BelowCenterLine: WordBool; safecall;
    function Get_Tools: IToolInTurrets; safecall;
    function Get_AxisPoint1X: Double; safecall;
    function Get_AxisPoint1Y: Double; safecall;
    function Get_AxisPoint1Z: Double; safecall;
    function Get_AxisPoint2X: Double; safecall;
    function Get_AxisPoint2Y: Double; safecall;
    function Get_AxisPoint2Z: Double; safecall;
    function Get_RefPointX: Double; safecall;
    function Get_RefPointY: Double; safecall;
    function Get_RefPointZ: Double; safecall;
    function GetSolidGeometry: IDrawing; safecall;
    procedure CalcSimulationShift(const Tool: IMillTool; X: Double; Y: Double; Z: Double; 
                                  out XShift: Double; out YShift: Double; out ZShift: Double); safecall;
    function IsSame(const Turret2: IToolTurret): WordBool; safecall;
    function CalcSimulationRotationAngle(const Tool: IMillTool; const Path: IPath; 
                                         ToolVectorX: Double; ToolVectorY: Double; 
                                         ToolVectorZ: Double): Double; safecall;
    function CalcSimulationPartShiftZ(const Tool: IMillTool): Double; safecall;
    procedure CalcSimulationShift2(const Tool: IMillTool; out XShift: Double; out YShift: Double; 
                                   out ZShift: Double); safecall;
    property Name: WideString read Get_Name;
    property type_: AcamTurretType read Get_type_;
    property Axis: AcamTurretAxis read Get_Axis;
    property HomeX: Double read Get_HomeX;
    property HomeY: Double read Get_HomeY;
    property HomeZ: Double read Get_HomeZ;
    property BelowCenterLine: WordBool read Get_BelowCenterLine;
    property Tools: IToolInTurrets read Get_Tools;
    property AxisPoint1X: Double read Get_AxisPoint1X;
    property AxisPoint1Y: Double read Get_AxisPoint1Y;
    property AxisPoint1Z: Double read Get_AxisPoint1Z;
    property AxisPoint2X: Double read Get_AxisPoint2X;
    property AxisPoint2Y: Double read Get_AxisPoint2Y;
    property AxisPoint2Z: Double read Get_AxisPoint2Z;
    property RefPointX: Double read Get_RefPointX;
    property RefPointY: Double read Get_RefPointY;
    property RefPointZ: Double read Get_RefPointZ;
  end;

// *********************************************************************//
// DispIntf:  IToolTurretDisp
// Flags:     (5056) Dual NonExtensible OleAutomation Restricted Dispatchable
// GUID:      {9A69AF21-63F1-434D-A474-9BAB9236DC4D}
// *********************************************************************//
  IToolTurretDisp = dispinterface
    ['{9A69AF21-63F1-434D-A474-9BAB9236DC4D}']
    property Name: WideString readonly dispid 1;
    property type_: AcamTurretType readonly dispid 2;
    property Axis: AcamTurretAxis readonly dispid 3;
    property HomeX: Double readonly dispid 4;
    property HomeY: Double readonly dispid 5;
    property HomeZ: Double readonly dispid 6;
    property BelowCenterLine: WordBool readonly dispid 7;
    property Tools: IToolInTurrets readonly dispid 8;
    property AxisPoint1X: Double readonly dispid 9;
    property AxisPoint1Y: Double readonly dispid 10;
    property AxisPoint1Z: Double readonly dispid 11;
    property AxisPoint2X: Double readonly dispid 12;
    property AxisPoint2Y: Double readonly dispid 13;
    property AxisPoint2Z: Double readonly dispid 14;
    property RefPointX: Double readonly dispid 15;
    property RefPointY: Double readonly dispid 16;
    property RefPointZ: Double readonly dispid 17;
    function GetSolidGeometry: IDrawing; dispid 18;
    procedure CalcSimulationShift(const Tool: IMillTool; X: Double; Y: Double; Z: Double; 
                                  out XShift: Double; out YShift: Double; out ZShift: Double); dispid 19;
    function IsSame(const Turret2: IToolTurret): WordBool; dispid 20;
    function CalcSimulationRotationAngle(const Tool: IMillTool; const Path: IPath; 
                                         ToolVectorX: Double; ToolVectorY: Double; 
                                         ToolVectorZ: Double): Double; dispid 21;
    function CalcSimulationPartShiftZ(const Tool: IMillTool): Double; dispid 22;
    procedure CalcSimulationShift2(const Tool: IMillTool; out XShift: Double; out YShift: Double; 
                                   out ZShift: Double); dispid 23;
  end;

// *********************************************************************//
// Interface: IToolInTurrets
// Flags:     (5056) Dual NonExtensible OleAutomation Restricted Dispatchable
// GUID:      {948C006C-FA94-4D20-B8EB-37EEEC772C16}
// *********************************************************************//
  IToolInTurrets = interface(IDispatch)
    ['{948C006C-FA94-4D20-B8EB-37EEEC772C16}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: Integer): IToolInTurret; safecall;
    function Get_Count: Integer; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
  end;

// *********************************************************************//
// DispIntf:  IToolInTurretsDisp
// Flags:     (5056) Dual NonExtensible OleAutomation Restricted Dispatchable
// GUID:      {948C006C-FA94-4D20-B8EB-37EEEC772C16}
// *********************************************************************//
  IToolInTurretsDisp = dispinterface
    ['{948C006C-FA94-4D20-B8EB-37EEEC772C16}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: Integer): IToolInTurret; dispid 0;
    property Count: Integer readonly dispid 1;
  end;

// *********************************************************************//
// Interface: IToolInTurret
// Flags:     (5056) Dual NonExtensible OleAutomation Restricted Dispatchable
// GUID:      {D244B451-4CC2-40B1-94CC-FC2DAB98A190}
// *********************************************************************//
  IToolInTurret = interface(IDispatch)
    ['{D244B451-4CC2-40B1-94CC-FC2DAB98A190}']
    function Get_Tool: IMillTool; safecall;
    function Get_RefPointX: Double; safecall;
    function Get_RefPointY: Double; safecall;
    function Get_RefPointZ: Double; safecall;
    procedure GetShiftForTool(const Turret: IToolTurret; out XShift: Double; out YShift: Double; 
                              out ZShift: Double); safecall;
    function GetRotationForTool(const Turret: IToolTurret): Double; safecall;
    property Tool: IMillTool read Get_Tool;
    property RefPointX: Double read Get_RefPointX;
    property RefPointY: Double read Get_RefPointY;
    property RefPointZ: Double read Get_RefPointZ;
  end;

// *********************************************************************//
// DispIntf:  IToolInTurretDisp
// Flags:     (5056) Dual NonExtensible OleAutomation Restricted Dispatchable
// GUID:      {D244B451-4CC2-40B1-94CC-FC2DAB98A190}
// *********************************************************************//
  IToolInTurretDisp = dispinterface
    ['{D244B451-4CC2-40B1-94CC-FC2DAB98A190}']
    property Tool: IMillTool readonly dispid 1;
    property RefPointX: Double readonly dispid 2;
    property RefPointY: Double readonly dispid 3;
    property RefPointZ: Double readonly dispid 4;
    procedure GetShiftForTool(const Turret: IToolTurret; out XShift: Double; out YShift: Double; 
                              out ZShift: Double); dispid 5;
    function GetRotationForTool(const Turret: IToolTurret): Double; dispid 6;
  end;

// *********************************************************************//
// Interface: IMultiDrillUnit
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {5801DE41-4550-4C9A-919F-EBEB20A58D4F}
// *********************************************************************//
  IMultiDrillUnit = interface(IDispatch)
    ['{5801DE41-4550-4C9A-919F-EBEB20A58D4F}']
    function Get_Name: WideString; safecall;
    function Get_Stations: IMDUToolStations; safecall;
    function GetSolidGeometry: IDrawing; safecall;
    procedure CalcSimulationShift(const Tool: IMillTool; X: Double; Y: Double; Z: Double; 
                                  out XShift: Double; out YShift: Double; out ZShift: Double); safecall;
    function GetToolLocationPoint(const Id: WideString): IMDUToolLocationPoint; safecall;
    property Name: WideString read Get_Name;
    property Stations: IMDUToolStations read Get_Stations;
  end;

// *********************************************************************//
// DispIntf:  IMultiDrillUnitDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {5801DE41-4550-4C9A-919F-EBEB20A58D4F}
// *********************************************************************//
  IMultiDrillUnitDisp = dispinterface
    ['{5801DE41-4550-4C9A-919F-EBEB20A58D4F}']
    property Name: WideString readonly dispid 1;
    property Stations: IMDUToolStations readonly dispid 2;
    function GetSolidGeometry: IDrawing; dispid 3;
    procedure CalcSimulationShift(const Tool: IMillTool; X: Double; Y: Double; Z: Double; 
                                  out XShift: Double; out YShift: Double; out ZShift: Double); dispid 4;
    function GetToolLocationPoint(const Id: WideString): IMDUToolLocationPoint; dispid 5;
  end;

// *********************************************************************//
// Interface: IMDUToolStations
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {220E23EE-5053-4F13-AD98-B0AA6D285C7E}
// *********************************************************************//
  IMDUToolStations = interface(IDispatch)
    ['{220E23EE-5053-4F13-AD98-B0AA6D285C7E}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: Integer): IMDUToolStation; safecall;
    function Get_Count: Integer; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
  end;

// *********************************************************************//
// DispIntf:  IMDUToolStationsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {220E23EE-5053-4F13-AD98-B0AA6D285C7E}
// *********************************************************************//
  IMDUToolStationsDisp = dispinterface
    ['{220E23EE-5053-4F13-AD98-B0AA6D285C7E}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: Integer): IMDUToolStation; dispid 0;
    property Count: Integer readonly dispid 1;
  end;

// *********************************************************************//
// Interface: IMDUToolStation
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {0B030BFF-A2F4-4257-8562-CCA102D80689}
// *********************************************************************//
  IMDUToolStation = interface(IDispatch)
    ['{0B030BFF-A2F4-4257-8562-CCA102D80689}']
    function Get_Active: WordBool; safecall;
    procedure Set_Active(pVal: WordBool); safecall;
    function GetSolidGeometry: IDrawing; safecall;
    function Get_ToolLocationPoints: IMDUToolLocationPoints; safecall;
    property Active: WordBool read Get_Active write Set_Active;
    property ToolLocationPoints: IMDUToolLocationPoints read Get_ToolLocationPoints;
  end;

// *********************************************************************//
// DispIntf:  IMDUToolStationDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {0B030BFF-A2F4-4257-8562-CCA102D80689}
// *********************************************************************//
  IMDUToolStationDisp = dispinterface
    ['{0B030BFF-A2F4-4257-8562-CCA102D80689}']
    property Active: WordBool dispid 1;
    function GetSolidGeometry: IDrawing; dispid 2;
    property ToolLocationPoints: IMDUToolLocationPoints readonly dispid 3;
  end;

// *********************************************************************//
// Interface: IMDUToolLocationPoints
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {F4B3BDFD-1862-4206-825D-E29A6904BA4D}
// *********************************************************************//
  IMDUToolLocationPoints = interface(IDispatch)
    ['{F4B3BDFD-1862-4206-825D-E29A6904BA4D}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: Integer): IMDUToolLocationPoint; safecall;
    function Get_Count: Integer; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
  end;

// *********************************************************************//
// DispIntf:  IMDUToolLocationPointsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {F4B3BDFD-1862-4206-825D-E29A6904BA4D}
// *********************************************************************//
  IMDUToolLocationPointsDisp = dispinterface
    ['{F4B3BDFD-1862-4206-825D-E29A6904BA4D}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: Integer): IMDUToolLocationPoint; dispid 0;
    property Count: Integer readonly dispid 1;
  end;

// *********************************************************************//
// Interface: IMDUToolLocationPoint
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {7B3E6811-CEA3-4F00-9CE3-FCCED3520D70}
// *********************************************************************//
  IMDUToolLocationPoint = interface(IDispatch)
    ['{7B3E6811-CEA3-4F00-9CE3-FCCED3520D70}']
    function Get_Tool: IMillTool; safecall;
    function Get_RefPointX: Double; safecall;
    function Get_RefPointY: Double; safecall;
    function Get_RefPointZ: Double; safecall;
    function Get_RefAxisX: Double; safecall;
    function Get_RefAxisY: Double; safecall;
    function Get_RefAxisZ: Double; safecall;
    function Get_Master: WordBool; safecall;
    procedure Set_Master(pVal: WordBool); safecall;
    function Get_Id: WideString; safecall;
    function Get_Number: Integer; safecall;
    function Get_ToolOffset: Integer; safecall;
    function Get_WorkOffset: Integer; safecall;
    function Get_Group: Integer; safecall;
    function Get_Station: IMDUToolStation; safecall;
    property Tool: IMillTool read Get_Tool;
    property RefPointX: Double read Get_RefPointX;
    property RefPointY: Double read Get_RefPointY;
    property RefPointZ: Double read Get_RefPointZ;
    property RefAxisX: Double read Get_RefAxisX;
    property RefAxisY: Double read Get_RefAxisY;
    property RefAxisZ: Double read Get_RefAxisZ;
    property Master: WordBool read Get_Master write Set_Master;
    property Id: WideString read Get_Id;
    property Number: Integer read Get_Number;
    property ToolOffset: Integer read Get_ToolOffset;
    property WorkOffset: Integer read Get_WorkOffset;
    property Group: Integer read Get_Group;
    property Station: IMDUToolStation read Get_Station;
  end;

// *********************************************************************//
// DispIntf:  IMDUToolLocationPointDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {7B3E6811-CEA3-4F00-9CE3-FCCED3520D70}
// *********************************************************************//
  IMDUToolLocationPointDisp = dispinterface
    ['{7B3E6811-CEA3-4F00-9CE3-FCCED3520D70}']
    property Tool: IMillTool readonly dispid 1;
    property RefPointX: Double readonly dispid 2;
    property RefPointY: Double readonly dispid 3;
    property RefPointZ: Double readonly dispid 4;
    property RefAxisX: Double readonly dispid 5;
    property RefAxisY: Double readonly dispid 6;
    property RefAxisZ: Double readonly dispid 7;
    property Master: WordBool dispid 8;
    property Id: WideString readonly dispid 9;
    property Number: Integer readonly dispid 10;
    property ToolOffset: Integer readonly dispid 11;
    property WorkOffset: Integer readonly dispid 12;
    property Group: Integer readonly dispid 13;
    property Station: IMDUToolStation readonly dispid 14;
  end;

// *********************************************************************//
// Interface: IMillData
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {CBA3E9D6-4A22-11D2-9874-00104B4AF281}
// *********************************************************************//
  IMillData = interface(IDispatch)
    ['{CBA3E9D6-4A22-11D2-9874-00104B4AF281}']
    function Get_FinalDepth: Single; safecall;
    procedure Set_FinalDepth(pVal: Single); safecall;
    function Get_SafeRapidLevel: Single; safecall;
    procedure Set_SafeRapidLevel(pVal: Single); safecall;
    function Get_RapidDownTo: Single; safecall;
    procedure Set_RapidDownTo(pVal: Single); safecall;
    function Get_MaterialTop: Single; safecall;
    procedure Set_MaterialTop(pVal: Single); safecall;
    function Get_NumberOfCuts: Smallint; safecall;
    procedure Set_NumberOfCuts(pVal: Smallint); safecall;
    function Get_ToolNumber: Integer; safecall;
    procedure Set_ToolNumber(pVal: Integer); safecall;
    function Get_OffsetNumber: Integer; safecall;
    procedure Set_OffsetNumber(pVal: Integer); safecall;
    function Get_Diameter: Single; safecall;
    procedure Set_Diameter(pVal: Single); safecall;
    function Get_SpindleSpeed: Single; safecall;
    procedure Set_SpindleSpeed(pVal: Single); safecall;
    function Get_DownFeed: Single; safecall;
    procedure Set_DownFeed(pVal: Single); safecall;
    function Get_CutFeed: Single; safecall;
    procedure Set_CutFeed(pVal: Single); safecall;
    function Get_Stock: Single; safecall;
    procedure Set_Stock(pVal: Single); safecall;
    function Get_WidthOfCut: Single; safecall;
    procedure Set_WidthOfCut(pVal: Single); safecall;
    function Get_CutDirection: Single; safecall;
    procedure Set_CutDirection(pVal: Single); safecall;
    function Get_Coolant: AcamCoolant; safecall;
    procedure Set_Coolant(pVal: AcamCoolant); safecall;
    function Get_OpNo: Smallint; safecall;
    procedure Set_OpNo(pVal: Smallint); safecall;
    function Get_McComp: AcamComp; safecall;
    procedure Set_McComp(pVal: AcamComp); safecall;
    function Get_CompOnRapid: WordBool; safecall;
    procedure Set_CompOnRapid(pVal: WordBool); safecall;
    function Get_XYCorners: AcamCorners; safecall;
    procedure Set_XYCorners(pVal: AcamCorners); safecall;
    function Get_LoopRadius: Single; safecall;
    procedure Set_LoopRadius(pVal: Single); safecall;
    function Get_KnifeLoops: WordBool; safecall;
    procedure Set_KnifeLoops(pVal: WordBool); safecall;
    function Get_ProcessType: Smallint; safecall;
    function Get_ZSubroutines: WordBool; safecall;
    procedure Set_ZSubroutines(pVal: WordBool); safecall;
    function Get_Bidirectional: WordBool; safecall;
    procedure Set_Bidirectional(pVal: WordBool); safecall;
    function Get_DepthsOfCutSpecified: WordBool; safecall;
    procedure Set_DepthsOfCutSpecified(pVal: WordBool); safecall;
    function Get_ThicknessFirstCut: Single; safecall;
    procedure Set_ThicknessFirstCut(pVal: Single); safecall;
    function Get_ThicknessLastCut: Single; safecall;
    procedure Set_ThicknessLastCut(pVal: Single); safecall;
    function Get_DrillType: AcamDrillType; safecall;
    procedure Set_DrillType(pVal: AcamDrillType); safecall;
    function Get_WhichHoles: AcamHoles; safecall;
    procedure Set_WhichHoles(pVal: AcamHoles); safecall;
    function Get_DrillSubroutines: WordBool; safecall;
    procedure Set_DrillSubroutines(pVal: WordBool); safecall;
    function Get_BottomOfHole: Single; safecall;
    procedure Set_BottomOfHole(pVal: Single); safecall;
    function Get_TraverseAtRPlane: WordBool; safecall;
    procedure Set_TraverseAtRPlane(pVal: WordBool); safecall;
    function Get_HoleDepthIsShoulder: WordBool; safecall;
    procedure Set_HoleDepthIsShoulder(pVal: WordBool); safecall;
    function Get_DwellTime: Single; safecall;
    procedure Set_DwellTime(pVal: Single); safecall;
    function Get_PeckDistance: Single; safecall;
    procedure Set_PeckDistance(pVal: Single); safecall;
    function Get_DrillFeed: Single; safecall;
    procedure Set_DrillFeed(pVal: Single); safecall;
    function Get_ThreadPitch: Single; safecall;
    procedure Set_ThreadPitch(pVal: Single); safecall;
    function Get_GivenHoleDiameter: Double; safecall;
    procedure Set_GivenHoleDiameter(pVal: Double); safecall;
    function Get_SideAngle: Single; safecall;
    procedure Set_SideAngle(pVal: Single); safecall;
    function Get_TopRadius: Single; safecall;
    procedure Set_TopRadius(pVal: Single); safecall;
    function Get_BottomRadius: Single; safecall;
    procedure Set_BottomRadius(pVal: Single); safecall;
    function Get_SlopeMaxError: Single; safecall;
    procedure Set_SlopeMaxError(pVal: Single); safecall;
    function Get_MaxDepthPerCut: Single; safecall;
    procedure Set_MaxDepthPerCut(pVal: Single); safecall;
    function Get_Sides: AcamSides; safecall;
    procedure Set_Sides(pVal: AcamSides); safecall;
    function Get_PocketType: AcamPocketType; safecall;
    procedure Set_PocketType(pVal: AcamPocketType); safecall;
    function Get_FinalPassIsland: AcamFinalPass; safecall;
    procedure Set_FinalPassIsland(pVal: AcamFinalPass); safecall;
    function Get_StartCutting: AcamStartPocket; safecall;
    procedure Set_StartCutting(pVal: AcamStartPocket); safecall;
    function Get_Attribute(const Index: WideString): OleVariant; safecall;
    procedure Set_Attribute(const Index: WideString; pVal: OleVariant); safecall;
    function RoughFinish: IPaths; safecall;
    function DrillTap: IPaths; safecall;
    procedure SetSideProfile(const Path: IPath; RefPtX: Double; RefPtY: Double); safecall;
    function Pocket: IPaths; safecall;
    function ManualToolPath(StartX: Double; StartY: Double; StartZ: Double): IMillManualToolPath; safecall;
    function Get_EngraveType: AcamEngraveType; safecall;
    procedure Set_EngraveType(pVal: AcamEngraveType); safecall;
    function Get_EngraveCornerAngleLimit: Single; safecall;
    procedure Set_EngraveCornerAngleLimit(pVal: Single); safecall;
    function Get_ChordError: Single; safecall;
    procedure Set_ChordError(pVal: Single); safecall;
    function Get_StepLength: Single; safecall;
    procedure Set_StepLength(pVal: Single); safecall;
    function Engrave: IPaths; safecall;
    function Get_DepthOfCut: Single; safecall;
    procedure Set_DepthOfCut(pVal: Single); safecall;
    function Get_FeedDownDistance: Single; safecall;
    procedure Set_FeedDownDistance(pVal: Single); safecall;
    function Get_ToolAngleType: AcamToolAngleType; safecall;
    procedure Set_ToolAngleType(pVal: AcamToolAngleType); safecall;
    function Get_ToolAngle: Double; safecall;
    procedure Set_ToolAngle(pVal: Double); safecall;
    function Get_PolylineToolSide: AcamToolSide; safecall;
    procedure Set_PolylineToolSide(pVal: AcamToolSide); safecall;
    function CutPolylines: IPaths; safecall;
    function Get_DrillGlobalLinear: WordBool; safecall;
    procedure Set_DrillGlobalLinear(pVal: WordBool); safecall;
    procedure Set_RetractPartial(pVal: WordBool); safecall;
    function Get_RetractPartial: WordBool; safecall;
    function MachineSurfaces: IPaths; safecall;
    procedure Set_SurfaceMCAction(pVal: AcamSurfaceMCAction); safecall;
    procedure SetSurfaceMCPoints(X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                                 Z2: Double); safecall;
    procedure Set_SurfaceMCAxisType(pVal: AcamAxis); safecall;
    procedure Set_SurfaceMCSideToolAxis(Param1: AcamSideToolAxis); safecall;
    procedure Set_SurfaceMCSideCheckFoulAtEdge(Param1: WordBool); safecall;
    procedure SetSurfaceMCBoundary(const Paths: IPaths); safecall;
    procedure Set_SurfaceMCMethod(pVal: AcamSurfaceMCMethod); safecall;
    procedure Set_CuspHeight(pVal: Single); safecall;
    procedure Set_StartAngle(pVal: Double); safecall;
    procedure Set_EndAngle(pVal: Double); safecall;
    procedure Set_StepAngle(pVal: Double); safecall;
    procedure Set_FacetToleranceMultiplier(pVal: Double); safecall;
    procedure Set_SurfaceMCCW(pVal: WordBool); safecall;
    procedure Set_SurfaceMC5AxisAngle(Param1: Double); safecall;
    procedure Set_CheckFoulCurrentSurface(Param1: WordBool); safecall;
    procedure Set_CheckFoulOtherMachinedSurfaces(Param1: WordBool); safecall;
    procedure Set_SurfaceMCRoughingUsePreviousMachining(Param1: WordBool); safecall;
    procedure SetSurfaceMCIntersectionData(const Surface1: ISurface; const Surface2: ISurface; 
                                           X1: Double; Y1: Double; Z1: Double; X2: Double; 
                                           Y2: Double; Z2: Double); safecall;
    procedure Set_SurfaceMCZOrder(pVal: AcamSurfaceMCZOrder); safecall;
    procedure Set_SurfaceRestMCType(Param1: AcamRestMCType); safecall;
    procedure Set_InnerRadius(pVal: Double); safecall;
    procedure Set_OuterRadius(pVal: Double); safecall;
    procedure Set_SurfaceMillingType(pVal: AcamSurfaceMillingType); safecall;
    procedure Set_NoUpdate(pVal: WordBool); safecall;
    procedure Set_ToolVectorX(pVal: Single); safecall;
    procedure Set_ToolVectorY(pVal: Single); safecall;
    procedure Set_ToolVectorZ(pVal: Single); safecall;
    procedure Set_RotationAngle(pVal: Double); safecall;
    procedure Set_TiltAngle(pVal: Double); safecall;
    procedure Set_EndFaceMethod(pVal: AcamEndFaceMethod); safecall;
    function GetAttributeCount: Integer; safecall;
    function GetAttributeName(Index: Integer): WideString; safecall;
    procedure SetWorkAreaForYAxis(const Path: IPath); safecall;
    procedure RotateYAxisWorkArea(Angle: Double); safecall;
    procedure SetSurfaceDriveCurve(const Path: IPath); safecall;
    procedure DeleteAttribute(const Index: WideString); safecall;
    procedure Set_PocketOrder(pVal: AcamPocketOrder); safecall;
    function Get_PocketOrder: AcamPocketOrder; safecall;
    procedure CalculateFeedsAndSpeed(Drill: WordBool); safecall;
    procedure Set_SurfaceMCOptimiseAngle(pVal: Double); safecall;
    procedure Set_SurfaceMCLeadAndLinks(pVal: WordBool); safecall;
    procedure Set_SurfaceMCLeadExtensionLength(pVal: Double); safecall;
    procedure Set_SurfaceMCLeadRampLength(pVal: Double); safecall;
    procedure Set_SurfaceMCLeadArcRadius(pVal: Double); safecall;
    procedure Set_SurfaceMCLeadRampAngle(pVal: Double); safecall;
    procedure Set_SurfaceMCLeadSmoothLinks(pVal: WordBool); safecall;
    procedure Set_SurfaceMCUpperZ(pVal: Double); safecall;
    procedure Set_SurfaceMCLowerZ(pVal: Double); safecall;
    function Get_ProcessType2: AcamProcessType; safecall;
    procedure Set_ProcessType2(pVal: AcamProcessType); safecall;
    procedure Set_SurfaceRestMCPrevToolDia(pVal: Double); safecall;
    function Get_SurfaceRestMCPrevToolDia: Double; safecall;
    function Get_SurfaceMCAction: AcamSurfaceMCAction; safecall;
    function Get_SurfaceMCAxisType: AcamAxis; safecall;
    function Get_SurfaceMCMethod: AcamSurfaceMCMethod; safecall;
    function Get_CuspHeight: Single; safecall;
    function Get_StartAngle: Double; safecall;
    function Get_EndAngle: Double; safecall;
    function Get_StepAngle: Double; safecall;
    function Get_FacetToleranceMultiplier: Double; safecall;
    function Get_SurfaceMCCW: WordBool; safecall;
    function Get_SurfaceMCZOrder: AcamSurfaceMCZOrder; safecall;
    function Get_InnerRadius: Double; safecall;
    function Get_OuterRadius: Double; safecall;
    function Get_SurfaceMillingType: AcamSurfaceMillingType; safecall;
    function Get_EndFaceMethod: AcamEndFaceMethod; safecall;
    function Get_SurfaceMCOptimiseAngle: Double; safecall;
    function Get_SurfaceMCLeadAndLinks: WordBool; safecall;
    function Get_SurfaceMCLeadExtensionLength: Double; safecall;
    function Get_SurfaceMCLeadRampLength: Double; safecall;
    function Get_SurfaceMCLeadArcRadius: Double; safecall;
    function Get_SurfaceMCLeadRampAngle: Double; safecall;
    function Get_SurfaceMCLeadSmoothLinks: WordBool; safecall;
    function Get_SurfaceMCUpperZ: Double; safecall;
    function Get_SurfaceMCLowerZ: Double; safecall;
    function Get_EngraveCornerAngleMin: Single; safecall;
    procedure Set_EngraveCornerAngleMin(pVal: Single); safecall;
    function Get_AutoZ: WordBool; safecall;
    procedure Set_AutoZ(pVal: WordBool); safecall;
    function Get_AutoZMaxDepthOfCut: Single; safecall;
    procedure Set_AutoZMaxDepthOfCut(pVal: Single); safecall;
    function Get_AutoZStockZ: Single; safecall;
    procedure Set_AutoZStockZ(pVal: Single); safecall;
    function Get_AutoZMinDepthOfCut: Single; safecall;
    procedure Set_AutoZMinDepthOfCut(pVal: Single); safecall;
    function Get_AutoZRampAngle: Single; safecall;
    procedure Set_AutoZRampAngle(pVal: Single); safecall;
    function Get_ToolVectorX: Single; safecall;
    function Get_ToolVectorY: Single; safecall;
    function Get_ToolVectorZ: Single; safecall;
    function Get_RotationAngle: Double; safecall;
    function Get_TiltAngle: Double; safecall;
    function Get_StockXY: Single; safecall;
    procedure Set_StockXY(pVal: Single); safecall;
    function Get_StockZ: Single; safecall;
    procedure Set_StockZ(pVal: Single); safecall;
    function MachineSolid: IPaths; safecall;
    function Get_HelicalInterpolation: WordBool; safecall;
    procedure Set_HelicalInterpolation(pVal: WordBool); safecall;
    function Get_SurfaceMCToolCanUndercut: WordBool; safecall;
    procedure Set_SurfaceMCToolCanUndercut(pVal: WordBool); safecall;
    function Get_SurfaceMCCutInnerSurfaces: WordBool; safecall;
    procedure Set_SurfaceMCCutInnerSurfaces(pVal: WordBool); safecall;
    function Get_SurfaceMCUseFlatAreas: WordBool; safecall;
    procedure Set_SurfaceMCUseFlatAreas(pVal: WordBool); safecall;
    procedure SetStlOrSolidAsMaterial; safecall;
    function Get_SideTiltAngle: Double; safecall;
    procedure Set_SideTiltAngle(pVal: Double); safecall;
    function Get_DirectionAngle: Double; safecall;
    procedure Set_DirectionAngle(pVal: Double); safecall;
    function Get_AutoZRapidLevelIsAbsolute: WordBool; safecall;
    procedure Set_AutoZRapidLevelIsAbsolute(pVal: WordBool); safecall;
    function Get_OpSequenceNo: Integer; safecall;
    function Get_OpGroup: Integer; safecall;
    function Get_RoughFinishUsePreviousMachining: WordBool; safecall;
    procedure Set_RoughFinishUsePreviousMachining(pVal: WordBool); safecall;
    function Get_PocketUsePreviousMachining: WordBool; safecall;
    procedure Set_PocketUsePreviousMachining(pVal: WordBool); safecall;
    function Get_RoughFinishPreMCOverlap: Single; safecall;
    procedure Set_RoughFinishPreMCOverlap(pVal: Single); safecall;
    function Saw: IPaths; safecall;
    function Get_SawInternalCorners: AcamSawCornerType; safecall;
    procedure Set_SawInternalCorners(pVal: AcamSawCornerType); safecall;
    function Get_SawExternalCorners: AcamSawCornerType; safecall;
    procedure Set_SawExternalCorners(pVal: AcamSawCornerType); safecall;
    function Get_SawHeadPosition: AcamSawHeadPosition; safecall;
    procedure Set_SawHeadPosition(pVal: AcamSawHeadPosition); safecall;
    function Get_SawInternalCornerDistance: Double; safecall;
    procedure Set_SawInternalCornerDistance(pVal: Double); safecall;
    function Get_SawExternalCornerDistance: Double; safecall;
    procedure Set_SawExternalCornerDistance(pVal: Double); safecall;
    function Get_SawAngle: Double; safecall;
    procedure Set_SawAngle(pVal: Double); safecall;
    procedure Set_SawResetElementAngles(Param1: WordBool); safecall;
    function Get_OverlapOnOpenElements: Double; safecall;
    procedure Set_OverlapOnOpenElements(pVal: Double); safecall;
    function Get_NoUpdate: WordBool; safecall;
    function Get_SpindleCW: WordBool; safecall;
    function Get_SawIncludeArcs: WordBool; safecall;
    procedure Set_SawIncludeArcs(pVal: WordBool); safecall;
    function Get_SawMinimumArcRadius: Double; safecall;
    procedure Set_SawMinimumArcRadius(pVal: Double); safecall;
    function Get_SawOpenEnds: AcamSawCornerType; safecall;
    procedure Set_SawOpenEnds(pVal: AcamSawCornerType); safecall;
    function Get_SawOpenEndsDistance: Double; safecall;
    procedure Set_SawOpenEndsDistance(pVal: Double); safecall;
    procedure Set_OpGroup(pVal: Integer); safecall;
    function Get_MillDataMachiningEngine: IMillDataMachiningEngine; safecall;
    procedure SetAxis(X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; Z2: Double); safecall;
    function Get_MaxToMin: WordBool; safecall;
    procedure Set_MaxToMin(pVal: WordBool); safecall;
    function Get_RoughFinishNumberOfCuts: Integer; safecall;
    procedure Set_RoughFinishNumberOfCuts(pVal: Integer); safecall;
    function Get_WidthsOfCutSpecified: WordBool; safecall;
    procedure Set_WidthsOfCutSpecified(pVal: WordBool); safecall;
    function Get_WidthFirstCut: Single; safecall;
    procedure Set_WidthFirstCut(pVal: Single); safecall;
    function Get_WidthLastCut: Single; safecall;
    procedure Set_WidthLastCut(pVal: Single); safecall;
    function Get_InitialStock: Single; safecall;
    procedure Set_InitialStock(pVal: Single); safecall;
    procedure SetSurfaceDriveCurves(const Path: IPaths); safecall;
    function Get_SurfaceMCDriveCurveChordError: Single; safecall;
    procedure Set_SurfaceMCDriveCurveChordError(pVal: Single); safecall;
    procedure AssociateGeometry(const Geo: IDispatch; Flag: Integer); safecall;
    procedure AssociateToolPaths(const Path: IPaths); safecall;
    procedure SetUpdateFunction(const FunctionName: WideString); safecall;
    procedure SetEditFunction(const FunctionName: WideString); safecall;
    function Get_AttributeOp(const Index: WideString): OleVariant; safecall;
    procedure Set_AttributeOp(const Index: WideString; pVal: OleVariant); safecall;
    procedure SetSelectForStyleFunction(const FunctionName: WideString); safecall;
    function GetGeometries: IAlphacamObjects; safecall;
    procedure SetBeforeAddGeometriesFunction(const FunctionName: WideString); safecall;
    procedure SetBeforeRemoveGeometryFunction(const FunctionName: WideString); safecall;
    procedure SetBeforeChangeToolFunction(const FunctionName: WideString); safecall;
    procedure SetBeforeMoveToOwnOpFunction(const FunctionName: WideString); safecall;
    function MachineSolidsAndSurfaces: IPaths; safecall;
    function Get_LinkMethod: AcamLinkMethod; safecall;
    procedure Set_LinkMethod(pVal: AcamLinkMethod); safecall;
    function Get_AutoZSetStockToUpperLevel: WordBool; safecall;
    procedure Set_AutoZSetStockToUpperLevel(pVal: WordBool); safecall;
    function Get_UseLocalOrdering: WordBool; safecall;
    procedure Set_UseLocalOrdering(pVal: WordBool); safecall;
    procedure RemoveGeometry(const Geo: IDispatch; Type_: AcamAssociateType); safecall;
    procedure AddGeometry(const Geo: IDispatch; Type_: AcamAssociateType); safecall;
    function Get_CheckFoulNonMachinedSurfacesOrSolids: WordBool; safecall;
    procedure Set_CheckFoulNonMachinedSurfacesOrSolids(pVal: WordBool); safecall;
    function Get_PolylineMcComp: WordBool; safecall;
    procedure Set_PolylineMcComp(pVal: WordBool); safecall;
    function Get_IsDrilling: WordBool; safecall;
    function Get_ChamferDepth: Single; safecall;
    procedure Set_ChamferDepth(pVal: Single); safecall;
    function Get_DrillLocalLinear: WordBool; safecall;
    procedure Set_DrillLocalLinear(pVal: WordBool); safecall;
    function GetMaterials: IAlphacamObjects; safecall;
    function GetLeadData: ILeadData; safecall;
    procedure SetLeadData(const LD: ILeadData); safecall;
    function GetLeadData3D: ILeadData3D; safecall;
    procedure SetLeadData3D(const LD: ILeadData3D); safecall;
    procedure ProgramStop; safecall;
    function Get_WheelCutData: IWheelCutData; safecall;
    function Get_BottomToTop: WordBool; safecall;
    procedure Set_BottomToTop(pVal: WordBool); safecall;
    function Get_Cut2GeosData: ICut2GeosData; safecall;
    function Get_InitialDepthOfCut: Single; safecall;
    procedure Set_InitialDepthOfCut(pVal: Single); safecall;
    function Get_WheelCutSurfaceData: IWheelCutSurfaceData; safecall;
    function Get_AddInName: WideString; safecall;
    procedure SetBitmap(const BmpFileName: WideString); safecall;
    function Get_AddInCLSAccessCode: Integer; safecall;
    procedure Set_AddInCLSAccessCode(pVal: Integer); safecall;
    function GetTagData: ITagData; safecall;
    procedure SetTagData(const TD: ITagData); safecall;
    function GetGeoLayer: WideString; safecall;
    procedure DeleteAttributeOp(const Index: WideString); safecall;
    function Get_AutoBreakOutCut: WordBool; safecall;
    procedure Set_AutoBreakOutCut(pVal: WordBool); safecall;
    function Get_AutoBreakOutCutLength: Double; safecall;
    procedure Set_AutoBreakOutCutLength(pVal: Double); safecall;
    function Get_DrillAutoZBlindHoles: AcamDrillAutoZBlindHoles; safecall;
    procedure Set_DrillAutoZBlindHoles(pVal: AcamDrillAutoZBlindHoles); safecall;
    function Get_DrillAutoZThroughHoles: AcamDrillAutoZThroughHoles; safecall;
    procedure Set_DrillAutoZThroughHoles(pVal: AcamDrillAutoZThroughHoles); safecall;
    function Get_PolylineTangencyTolerance: Double; safecall;
    procedure Set_PolylineTangencyTolerance(pVal: Double); safecall;
    function Get_SpeedType: AcamLatheSpeed; safecall;
    procedure Set_SpeedType(pVal: AcamLatheSpeed); safecall;
    function Get_FeedType: AcamLatheFeed; safecall;
    procedure Set_FeedType(pVal: AcamLatheFeed); safecall;
    function CreateDummyOperation(const OpName: WideString): IPath; safecall;
    procedure SetParentOperation(const ToolPathInParentOp: IPath; HideToolPaths: WordBool); safecall;
    function Get_AutoMCBoundaries: WordBool; safecall;
    procedure Set_AutoMCBoundaries(pVal: WordBool); safecall;
    function Get_AutoKeepMCBoundaries: WordBool; safecall;
    procedure Set_AutoKeepMCBoundaries(pVal: WordBool); safecall;
    procedure GetTargetPosition(out X: Double; out Y: Double; out Z: Double); safecall;
    procedure SetTargetPosition(X: Double; Y: Double; Z: Double); safecall;
    procedure MoveMaterial; safecall;
    procedure GetTargetRelativePosition(out X: Double; out Y: Double; out Z: Double); safecall;
    procedure SetTargetRelativePosition(X: Double; Y: Double; Z: Double); safecall;
    function Get_SolidFaceTrackBottomZLevel: WordBool; safecall;
    procedure Set_SolidFaceTrackBottomZLevel(pVal: WordBool); safecall;
    function Get_SolidFaceGlobalLinearNC: WordBool; safecall;
    procedure Set_SolidFaceGlobalLinearNC(pVal: WordBool); safecall;
    function Get_SolidFacePerpToLowerEdge: WordBool; safecall;
    procedure Set_SolidFacePerpToLowerEdge(pVal: WordBool); safecall;
    function Get_SolidFaceZTolerance: Double; safecall;
    procedure Set_SolidFaceZTolerance(pVal: Double); safecall;
    function Get_SolidFaceStartPointInside: AcamStartPoint; safecall;
    procedure Set_SolidFaceStartPointInside(pVal: AcamStartPoint); safecall;
    function Get_SolidFaceStartPointOutside: AcamStartPoint; safecall;
    procedure Set_SolidFaceStartPointOutside(pVal: AcamStartPoint); safecall;
    function Get_SolidFaceCutDirection: AcamCutDirection; safecall;
    procedure Set_SolidFaceCutDirection(pVal: AcamCutDirection); safecall;
    function Get_JetMCProgrammingLevel: Double; safecall;
    procedure Set_JetMCProgrammingLevel(pVal: Double); safecall;
    function Get_JetMCSimulationLength: Double; safecall;
    procedure Set_JetMCSimulationLength(pVal: Double); safecall;
    function Get_JetMCStandOffDistance: Double; safecall;
    procedure Set_JetMCStandOffDistance(pVal: Double); safecall;
    function JetMCProfiling: IPaths; safecall;
    function JetMCClearArea: IPaths; safecall;
    function JetMCCutHoles: IPaths; safecall;
    function Polish: IPaths; safecall;
    function Get_PolishStyle: AcamPolishStyle; safecall;
    procedure Set_PolishStyle(pVal: AcamPolishStyle); safecall;
    function Get_PolishStepOver: Double; safecall;
    procedure Set_PolishStepOver(pVal: Double); safecall;
    function Get_PolishToolOverlap: Double; safecall;
    procedure Set_PolishToolOverlap(pVal: Double); safecall;
    function Get_PolishEllipseH1: Double; safecall;
    procedure Set_PolishEllipseH1(pVal: Double); safecall;
    function Get_PolishEllipseH2: Double; safecall;
    procedure Set_PolishEllipseH2(pVal: Double); safecall;
    function Get_PolishCircleDiameter: Double; safecall;
    procedure Set_PolishCircleDiameter(pVal: Double); safecall;
    function Get_PolishApproachPitch: Double; safecall;
    procedure Set_PolishApproachPitch(pVal: Double); safecall;
    function Get_PolishBoundariesOnly: WordBool; safecall;
    procedure Set_PolishBoundariesOnly(pVal: WordBool); safecall;
    function Get_SolidFaceCombineOpenEndedFaces: WordBool; safecall;
    procedure Set_SolidFaceCombineOpenEndedFaces(pVal: WordBool); safecall;
    function Get_SolidFaceTrimToAvoidCollisions: WordBool; safecall;
    procedure Set_SolidFaceTrimToAvoidCollisions(pVal: WordBool); safecall;
    function Get_SolidFaceAdditionalTrimAmount: Double; safecall;
    procedure Set_SolidFaceAdditionalTrimAmount(pVal: Double); safecall;
    function Get_DrillAlong2DLineBottomAtLineEnd: WordBool; safecall;
    procedure Set_DrillAlong2DLineBottomAtLineEnd(pVal: WordBool); safecall;
    function Get_DrillAlong2DLineHoleCenterZShift: Double; safecall;
    procedure Set_DrillAlong2DLineHoleCenterZShift(pVal: Double); safecall;
    function Get_AutoZEqualCuts: WordBool; safecall;
    procedure Set_AutoZEqualCuts(pVal: WordBool); safecall;
    function Get_SawPivotAtFullDepth: WordBool; safecall;
    procedure Set_SawPivotAtFullDepth(pVal: WordBool); safecall;
    function Get_SawInternalArcs: WordBool; safecall;
    procedure Set_SawInternalArcs(pVal: WordBool); safecall;
    function Get_SawInternalArcTilt: AcamSawInternalArcTilt; safecall;
    procedure Set_SawInternalArcTilt(pVal: AcamSawInternalArcTilt); safecall;
    function Get_SawInternalArcTiltAdjustment: Double; safecall;
    procedure Set_SawInternalArcTiltAdjustment(pVal: Double); safecall;
    function Get_SawScratchCut: WordBool; safecall;
    procedure Set_SawScratchCut(pVal: WordBool); safecall;
    function Get_SawScratchCutDepth: Double; safecall;
    procedure Set_SawScratchCutDepth(pVal: Double); safecall;
    function Get_SawScratchCutFirstDirection: AcamSawScratchCutFirstDirection; safecall;
    procedure Set_SawScratchCutFirstDirection(pVal: AcamSawScratchCutFirstDirection); safecall;
    function Get_SawMinToolPathLength: Double; safecall;
    procedure Set_SawMinToolPathLength(pVal: Double); safecall;
    function Get_SawMinGeometryLength: Double; safecall;
    procedure Set_SawMinGeometryLength(pVal: Double); safecall;
    function Get_SawFoulAvoidance: AcamSawFoulAvoidance; safecall;
    procedure Set_SawFoulAvoidance(pVal: AcamSawFoulAvoidance); safecall;
    procedure SetSawFoulAvoidanceGeometry(const Paths: IPaths); safecall;
    function Get_SawPlungeType: AcamSawPlungeType; safecall;
    procedure Set_SawPlungeType(pVal: AcamSawPlungeType); safecall;
    function Get_SawPlungeCutDepth: Double; safecall;
    procedure Set_SawPlungeCutDepth(pVal: Double); safecall;
    property FinalDepth: Single read Get_FinalDepth write Set_FinalDepth;
    property SafeRapidLevel: Single read Get_SafeRapidLevel write Set_SafeRapidLevel;
    property RapidDownTo: Single read Get_RapidDownTo write Set_RapidDownTo;
    property MaterialTop: Single read Get_MaterialTop write Set_MaterialTop;
    property NumberOfCuts: Smallint read Get_NumberOfCuts write Set_NumberOfCuts;
    property ToolNumber: Integer read Get_ToolNumber write Set_ToolNumber;
    property OffsetNumber: Integer read Get_OffsetNumber write Set_OffsetNumber;
    property Diameter: Single read Get_Diameter write Set_Diameter;
    property SpindleSpeed: Single read Get_SpindleSpeed write Set_SpindleSpeed;
    property DownFeed: Single read Get_DownFeed write Set_DownFeed;
    property CutFeed: Single read Get_CutFeed write Set_CutFeed;
    property Stock: Single read Get_Stock write Set_Stock;
    property WidthOfCut: Single read Get_WidthOfCut write Set_WidthOfCut;
    property CutDirection: Single read Get_CutDirection write Set_CutDirection;
    property Coolant: AcamCoolant read Get_Coolant write Set_Coolant;
    property OpNo: Smallint read Get_OpNo write Set_OpNo;
    property McComp: AcamComp read Get_McComp write Set_McComp;
    property CompOnRapid: WordBool read Get_CompOnRapid write Set_CompOnRapid;
    property XYCorners: AcamCorners read Get_XYCorners write Set_XYCorners;
    property LoopRadius: Single read Get_LoopRadius write Set_LoopRadius;
    property KnifeLoops: WordBool read Get_KnifeLoops write Set_KnifeLoops;
    property ProcessType: Smallint read Get_ProcessType;
    property ZSubroutines: WordBool read Get_ZSubroutines write Set_ZSubroutines;
    property Bidirectional: WordBool read Get_Bidirectional write Set_Bidirectional;
    property DepthsOfCutSpecified: WordBool read Get_DepthsOfCutSpecified write Set_DepthsOfCutSpecified;
    property ThicknessFirstCut: Single read Get_ThicknessFirstCut write Set_ThicknessFirstCut;
    property ThicknessLastCut: Single read Get_ThicknessLastCut write Set_ThicknessLastCut;
    property DrillType: AcamDrillType read Get_DrillType write Set_DrillType;
    property WhichHoles: AcamHoles read Get_WhichHoles write Set_WhichHoles;
    property DrillSubroutines: WordBool read Get_DrillSubroutines write Set_DrillSubroutines;
    property BottomOfHole: Single read Get_BottomOfHole write Set_BottomOfHole;
    property TraverseAtRPlane: WordBool read Get_TraverseAtRPlane write Set_TraverseAtRPlane;
    property HoleDepthIsShoulder: WordBool read Get_HoleDepthIsShoulder write Set_HoleDepthIsShoulder;
    property DwellTime: Single read Get_DwellTime write Set_DwellTime;
    property PeckDistance: Single read Get_PeckDistance write Set_PeckDistance;
    property DrillFeed: Single read Get_DrillFeed write Set_DrillFeed;
    property ThreadPitch: Single read Get_ThreadPitch write Set_ThreadPitch;
    property GivenHoleDiameter: Double read Get_GivenHoleDiameter write Set_GivenHoleDiameter;
    property SideAngle: Single read Get_SideAngle write Set_SideAngle;
    property TopRadius: Single read Get_TopRadius write Set_TopRadius;
    property BottomRadius: Single read Get_BottomRadius write Set_BottomRadius;
    property SlopeMaxError: Single read Get_SlopeMaxError write Set_SlopeMaxError;
    property MaxDepthPerCut: Single read Get_MaxDepthPerCut write Set_MaxDepthPerCut;
    property Sides: AcamSides read Get_Sides write Set_Sides;
    property PocketType: AcamPocketType read Get_PocketType write Set_PocketType;
    property FinalPassIsland: AcamFinalPass read Get_FinalPassIsland write Set_FinalPassIsland;
    property StartCutting: AcamStartPocket read Get_StartCutting write Set_StartCutting;
    property Attribute[const Index: WideString]: OleVariant read Get_Attribute write Set_Attribute;
    property EngraveType: AcamEngraveType read Get_EngraveType write Set_EngraveType;
    property EngraveCornerAngleLimit: Single read Get_EngraveCornerAngleLimit write Set_EngraveCornerAngleLimit;
    property ChordError: Single read Get_ChordError write Set_ChordError;
    property StepLength: Single read Get_StepLength write Set_StepLength;
    property DepthOfCut: Single read Get_DepthOfCut write Set_DepthOfCut;
    property FeedDownDistance: Single read Get_FeedDownDistance write Set_FeedDownDistance;
    property ToolAngleType: AcamToolAngleType read Get_ToolAngleType write Set_ToolAngleType;
    property ToolAngle: Double read Get_ToolAngle write Set_ToolAngle;
    property PolylineToolSide: AcamToolSide read Get_PolylineToolSide write Set_PolylineToolSide;
    property DrillGlobalLinear: WordBool read Get_DrillGlobalLinear write Set_DrillGlobalLinear;
    property RetractPartial: WordBool read Get_RetractPartial write Set_RetractPartial;
    property SurfaceMCAction: AcamSurfaceMCAction read Get_SurfaceMCAction write Set_SurfaceMCAction;
    property SurfaceMCAxisType: AcamAxis read Get_SurfaceMCAxisType write Set_SurfaceMCAxisType;
    property SurfaceMCSideToolAxis: AcamSideToolAxis write Set_SurfaceMCSideToolAxis;
    property SurfaceMCSideCheckFoulAtEdge: WordBool write Set_SurfaceMCSideCheckFoulAtEdge;
    property SurfaceMCMethod: AcamSurfaceMCMethod read Get_SurfaceMCMethod write Set_SurfaceMCMethod;
    property CuspHeight: Single read Get_CuspHeight write Set_CuspHeight;
    property StartAngle: Double read Get_StartAngle write Set_StartAngle;
    property EndAngle: Double read Get_EndAngle write Set_EndAngle;
    property StepAngle: Double read Get_StepAngle write Set_StepAngle;
    property FacetToleranceMultiplier: Double read Get_FacetToleranceMultiplier write Set_FacetToleranceMultiplier;
    property SurfaceMCCW: WordBool read Get_SurfaceMCCW write Set_SurfaceMCCW;
    property SurfaceMC5AxisAngle: Double write Set_SurfaceMC5AxisAngle;
    property CheckFoulCurrentSurface: WordBool write Set_CheckFoulCurrentSurface;
    property CheckFoulOtherMachinedSurfaces: WordBool write Set_CheckFoulOtherMachinedSurfaces;
    property SurfaceMCRoughingUsePreviousMachining: WordBool write Set_SurfaceMCRoughingUsePreviousMachining;
    property SurfaceMCZOrder: AcamSurfaceMCZOrder read Get_SurfaceMCZOrder write Set_SurfaceMCZOrder;
    property SurfaceRestMCType: AcamRestMCType write Set_SurfaceRestMCType;
    property InnerRadius: Double read Get_InnerRadius write Set_InnerRadius;
    property OuterRadius: Double read Get_OuterRadius write Set_OuterRadius;
    property SurfaceMillingType: AcamSurfaceMillingType read Get_SurfaceMillingType write Set_SurfaceMillingType;
    property NoUpdate: WordBool read Get_NoUpdate write Set_NoUpdate;
    property ToolVectorX: Single read Get_ToolVectorX write Set_ToolVectorX;
    property ToolVectorY: Single read Get_ToolVectorY write Set_ToolVectorY;
    property ToolVectorZ: Single read Get_ToolVectorZ write Set_ToolVectorZ;
    property RotationAngle: Double read Get_RotationAngle write Set_RotationAngle;
    property TiltAngle: Double read Get_TiltAngle write Set_TiltAngle;
    property EndFaceMethod: AcamEndFaceMethod read Get_EndFaceMethod write Set_EndFaceMethod;
    property PocketOrder: AcamPocketOrder read Get_PocketOrder write Set_PocketOrder;
    property SurfaceMCOptimiseAngle: Double read Get_SurfaceMCOptimiseAngle write Set_SurfaceMCOptimiseAngle;
    property SurfaceMCLeadAndLinks: WordBool read Get_SurfaceMCLeadAndLinks write Set_SurfaceMCLeadAndLinks;
    property SurfaceMCLeadExtensionLength: Double read Get_SurfaceMCLeadExtensionLength write Set_SurfaceMCLeadExtensionLength;
    property SurfaceMCLeadRampLength: Double read Get_SurfaceMCLeadRampLength write Set_SurfaceMCLeadRampLength;
    property SurfaceMCLeadArcRadius: Double read Get_SurfaceMCLeadArcRadius write Set_SurfaceMCLeadArcRadius;
    property SurfaceMCLeadRampAngle: Double read Get_SurfaceMCLeadRampAngle write Set_SurfaceMCLeadRampAngle;
    property SurfaceMCLeadSmoothLinks: WordBool read Get_SurfaceMCLeadSmoothLinks write Set_SurfaceMCLeadSmoothLinks;
    property SurfaceMCUpperZ: Double read Get_SurfaceMCUpperZ write Set_SurfaceMCUpperZ;
    property SurfaceMCLowerZ: Double read Get_SurfaceMCLowerZ write Set_SurfaceMCLowerZ;
    property ProcessType2: AcamProcessType read Get_ProcessType2 write Set_ProcessType2;
    property SurfaceRestMCPrevToolDia: Double read Get_SurfaceRestMCPrevToolDia write Set_SurfaceRestMCPrevToolDia;
    property EngraveCornerAngleMin: Single read Get_EngraveCornerAngleMin write Set_EngraveCornerAngleMin;
    property AutoZ: WordBool read Get_AutoZ write Set_AutoZ;
    property AutoZMaxDepthOfCut: Single read Get_AutoZMaxDepthOfCut write Set_AutoZMaxDepthOfCut;
    property AutoZStockZ: Single read Get_AutoZStockZ write Set_AutoZStockZ;
    property AutoZMinDepthOfCut: Single read Get_AutoZMinDepthOfCut write Set_AutoZMinDepthOfCut;
    property AutoZRampAngle: Single read Get_AutoZRampAngle write Set_AutoZRampAngle;
    property StockXY: Single read Get_StockXY write Set_StockXY;
    property StockZ: Single read Get_StockZ write Set_StockZ;
    property HelicalInterpolation: WordBool read Get_HelicalInterpolation write Set_HelicalInterpolation;
    property SurfaceMCToolCanUndercut: WordBool read Get_SurfaceMCToolCanUndercut write Set_SurfaceMCToolCanUndercut;
    property SurfaceMCCutInnerSurfaces: WordBool read Get_SurfaceMCCutInnerSurfaces write Set_SurfaceMCCutInnerSurfaces;
    property SurfaceMCUseFlatAreas: WordBool read Get_SurfaceMCUseFlatAreas write Set_SurfaceMCUseFlatAreas;
    property SideTiltAngle: Double read Get_SideTiltAngle write Set_SideTiltAngle;
    property DirectionAngle: Double read Get_DirectionAngle write Set_DirectionAngle;
    property AutoZRapidLevelIsAbsolute: WordBool read Get_AutoZRapidLevelIsAbsolute write Set_AutoZRapidLevelIsAbsolute;
    property OpSequenceNo: Integer read Get_OpSequenceNo;
    property OpGroup: Integer read Get_OpGroup write Set_OpGroup;
    property RoughFinishUsePreviousMachining: WordBool read Get_RoughFinishUsePreviousMachining write Set_RoughFinishUsePreviousMachining;
    property PocketUsePreviousMachining: WordBool read Get_PocketUsePreviousMachining write Set_PocketUsePreviousMachining;
    property RoughFinishPreMCOverlap: Single read Get_RoughFinishPreMCOverlap write Set_RoughFinishPreMCOverlap;
    property SawInternalCorners: AcamSawCornerType read Get_SawInternalCorners write Set_SawInternalCorners;
    property SawExternalCorners: AcamSawCornerType read Get_SawExternalCorners write Set_SawExternalCorners;
    property SawHeadPosition: AcamSawHeadPosition read Get_SawHeadPosition write Set_SawHeadPosition;
    property SawInternalCornerDistance: Double read Get_SawInternalCornerDistance write Set_SawInternalCornerDistance;
    property SawExternalCornerDistance: Double read Get_SawExternalCornerDistance write Set_SawExternalCornerDistance;
    property SawAngle: Double read Get_SawAngle write Set_SawAngle;
    property SawResetElementAngles: WordBool write Set_SawResetElementAngles;
    property OverlapOnOpenElements: Double read Get_OverlapOnOpenElements write Set_OverlapOnOpenElements;
    property SpindleCW: WordBool read Get_SpindleCW;
    property SawIncludeArcs: WordBool read Get_SawIncludeArcs write Set_SawIncludeArcs;
    property SawMinimumArcRadius: Double read Get_SawMinimumArcRadius write Set_SawMinimumArcRadius;
    property SawOpenEnds: AcamSawCornerType read Get_SawOpenEnds write Set_SawOpenEnds;
    property SawOpenEndsDistance: Double read Get_SawOpenEndsDistance write Set_SawOpenEndsDistance;
    property MillDataMachiningEngine: IMillDataMachiningEngine read Get_MillDataMachiningEngine;
    property MaxToMin: WordBool read Get_MaxToMin write Set_MaxToMin;
    property RoughFinishNumberOfCuts: Integer read Get_RoughFinishNumberOfCuts write Set_RoughFinishNumberOfCuts;
    property WidthsOfCutSpecified: WordBool read Get_WidthsOfCutSpecified write Set_WidthsOfCutSpecified;
    property WidthFirstCut: Single read Get_WidthFirstCut write Set_WidthFirstCut;
    property WidthLastCut: Single read Get_WidthLastCut write Set_WidthLastCut;
    property InitialStock: Single read Get_InitialStock write Set_InitialStock;
    property SurfaceMCDriveCurveChordError: Single read Get_SurfaceMCDriveCurveChordError write Set_SurfaceMCDriveCurveChordError;
    property AttributeOp[const Index: WideString]: OleVariant read Get_AttributeOp write Set_AttributeOp;
    property LinkMethod: AcamLinkMethod read Get_LinkMethod write Set_LinkMethod;
    property AutoZSetStockToUpperLevel: WordBool read Get_AutoZSetStockToUpperLevel write Set_AutoZSetStockToUpperLevel;
    property UseLocalOrdering: WordBool read Get_UseLocalOrdering write Set_UseLocalOrdering;
    property CheckFoulNonMachinedSurfacesOrSolids: WordBool read Get_CheckFoulNonMachinedSurfacesOrSolids write Set_CheckFoulNonMachinedSurfacesOrSolids;
    property PolylineMcComp: WordBool read Get_PolylineMcComp write Set_PolylineMcComp;
    property IsDrilling: WordBool read Get_IsDrilling;
    property ChamferDepth: Single read Get_ChamferDepth write Set_ChamferDepth;
    property DrillLocalLinear: WordBool read Get_DrillLocalLinear write Set_DrillLocalLinear;
    property WheelCutData: IWheelCutData read Get_WheelCutData;
    property BottomToTop: WordBool read Get_BottomToTop write Set_BottomToTop;
    property Cut2GeosData: ICut2GeosData read Get_Cut2GeosData;
    property InitialDepthOfCut: Single read Get_InitialDepthOfCut write Set_InitialDepthOfCut;
    property WheelCutSurfaceData: IWheelCutSurfaceData read Get_WheelCutSurfaceData;
    property AddInName: WideString read Get_AddInName;
    property AddInCLSAccessCode: Integer read Get_AddInCLSAccessCode write Set_AddInCLSAccessCode;
    property AutoBreakOutCut: WordBool read Get_AutoBreakOutCut write Set_AutoBreakOutCut;
    property AutoBreakOutCutLength: Double read Get_AutoBreakOutCutLength write Set_AutoBreakOutCutLength;
    property DrillAutoZBlindHoles: AcamDrillAutoZBlindHoles read Get_DrillAutoZBlindHoles write Set_DrillAutoZBlindHoles;
    property DrillAutoZThroughHoles: AcamDrillAutoZThroughHoles read Get_DrillAutoZThroughHoles write Set_DrillAutoZThroughHoles;
    property PolylineTangencyTolerance: Double read Get_PolylineTangencyTolerance write Set_PolylineTangencyTolerance;
    property SpeedType: AcamLatheSpeed read Get_SpeedType write Set_SpeedType;
    property FeedType: AcamLatheFeed read Get_FeedType write Set_FeedType;
    property AutoMCBoundaries: WordBool read Get_AutoMCBoundaries write Set_AutoMCBoundaries;
    property AutoKeepMCBoundaries: WordBool read Get_AutoKeepMCBoundaries write Set_AutoKeepMCBoundaries;
    property SolidFaceTrackBottomZLevel: WordBool read Get_SolidFaceTrackBottomZLevel write Set_SolidFaceTrackBottomZLevel;
    property SolidFaceGlobalLinearNC: WordBool read Get_SolidFaceGlobalLinearNC write Set_SolidFaceGlobalLinearNC;
    property SolidFacePerpToLowerEdge: WordBool read Get_SolidFacePerpToLowerEdge write Set_SolidFacePerpToLowerEdge;
    property SolidFaceZTolerance: Double read Get_SolidFaceZTolerance write Set_SolidFaceZTolerance;
    property SolidFaceStartPointInside: AcamStartPoint read Get_SolidFaceStartPointInside write Set_SolidFaceStartPointInside;
    property SolidFaceStartPointOutside: AcamStartPoint read Get_SolidFaceStartPointOutside write Set_SolidFaceStartPointOutside;
    property SolidFaceCutDirection: AcamCutDirection read Get_SolidFaceCutDirection write Set_SolidFaceCutDirection;
    property JetMCProgrammingLevel: Double read Get_JetMCProgrammingLevel write Set_JetMCProgrammingLevel;
    property JetMCSimulationLength: Double read Get_JetMCSimulationLength write Set_JetMCSimulationLength;
    property JetMCStandOffDistance: Double read Get_JetMCStandOffDistance write Set_JetMCStandOffDistance;
    property PolishStyle: AcamPolishStyle read Get_PolishStyle write Set_PolishStyle;
    property PolishStepOver: Double read Get_PolishStepOver write Set_PolishStepOver;
    property PolishToolOverlap: Double read Get_PolishToolOverlap write Set_PolishToolOverlap;
    property PolishEllipseH1: Double read Get_PolishEllipseH1 write Set_PolishEllipseH1;
    property PolishEllipseH2: Double read Get_PolishEllipseH2 write Set_PolishEllipseH2;
    property PolishCircleDiameter: Double read Get_PolishCircleDiameter write Set_PolishCircleDiameter;
    property PolishApproachPitch: Double read Get_PolishApproachPitch write Set_PolishApproachPitch;
    property PolishBoundariesOnly: WordBool read Get_PolishBoundariesOnly write Set_PolishBoundariesOnly;
    property SolidFaceCombineOpenEndedFaces: WordBool read Get_SolidFaceCombineOpenEndedFaces write Set_SolidFaceCombineOpenEndedFaces;
    property SolidFaceTrimToAvoidCollisions: WordBool read Get_SolidFaceTrimToAvoidCollisions write Set_SolidFaceTrimToAvoidCollisions;
    property SolidFaceAdditionalTrimAmount: Double read Get_SolidFaceAdditionalTrimAmount write Set_SolidFaceAdditionalTrimAmount;
    property DrillAlong2DLineBottomAtLineEnd: WordBool read Get_DrillAlong2DLineBottomAtLineEnd write Set_DrillAlong2DLineBottomAtLineEnd;
    property DrillAlong2DLineHoleCenterZShift: Double read Get_DrillAlong2DLineHoleCenterZShift write Set_DrillAlong2DLineHoleCenterZShift;
    property AutoZEqualCuts: WordBool read Get_AutoZEqualCuts write Set_AutoZEqualCuts;
    property SawPivotAtFullDepth: WordBool read Get_SawPivotAtFullDepth write Set_SawPivotAtFullDepth;
    property SawInternalArcs: WordBool read Get_SawInternalArcs write Set_SawInternalArcs;
    property SawInternalArcTilt: AcamSawInternalArcTilt read Get_SawInternalArcTilt write Set_SawInternalArcTilt;
    property SawInternalArcTiltAdjustment: Double read Get_SawInternalArcTiltAdjustment write Set_SawInternalArcTiltAdjustment;
    property SawScratchCut: WordBool read Get_SawScratchCut write Set_SawScratchCut;
    property SawScratchCutDepth: Double read Get_SawScratchCutDepth write Set_SawScratchCutDepth;
    property SawScratchCutFirstDirection: AcamSawScratchCutFirstDirection read Get_SawScratchCutFirstDirection write Set_SawScratchCutFirstDirection;
    property SawMinToolPathLength: Double read Get_SawMinToolPathLength write Set_SawMinToolPathLength;
    property SawMinGeometryLength: Double read Get_SawMinGeometryLength write Set_SawMinGeometryLength;
    property SawFoulAvoidance: AcamSawFoulAvoidance read Get_SawFoulAvoidance write Set_SawFoulAvoidance;
    property SawPlungeType: AcamSawPlungeType read Get_SawPlungeType write Set_SawPlungeType;
    property SawPlungeCutDepth: Double read Get_SawPlungeCutDepth write Set_SawPlungeCutDepth;
  end;

// *********************************************************************//
// DispIntf:  IMillDataDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {CBA3E9D6-4A22-11D2-9874-00104B4AF281}
// *********************************************************************//
  IMillDataDisp = dispinterface
    ['{CBA3E9D6-4A22-11D2-9874-00104B4AF281}']
    property FinalDepth: Single dispid 1;
    property SafeRapidLevel: Single dispid 2;
    property RapidDownTo: Single dispid 3;
    property MaterialTop: Single dispid 4;
    property NumberOfCuts: Smallint dispid 5;
    property ToolNumber: Integer dispid 6;
    property OffsetNumber: Integer dispid 7;
    property Diameter: Single dispid 8;
    property SpindleSpeed: Single dispid 9;
    property DownFeed: Single dispid 10;
    property CutFeed: Single dispid 11;
    property Stock: Single dispid 12;
    property WidthOfCut: Single dispid 13;
    property CutDirection: Single dispid 14;
    property Coolant: AcamCoolant dispid 15;
    property OpNo: Smallint dispid 16;
    property McComp: AcamComp dispid 17;
    property CompOnRapid: WordBool dispid 18;
    property XYCorners: AcamCorners dispid 19;
    property LoopRadius: Single dispid 20;
    property KnifeLoops: WordBool dispid 21;
    property ProcessType: Smallint readonly dispid 22;
    property ZSubroutines: WordBool dispid 23;
    property Bidirectional: WordBool dispid 24;
    property DepthsOfCutSpecified: WordBool dispid 25;
    property ThicknessFirstCut: Single dispid 26;
    property ThicknessLastCut: Single dispid 27;
    property DrillType: AcamDrillType dispid 28;
    property WhichHoles: AcamHoles dispid 29;
    property DrillSubroutines: WordBool dispid 30;
    property BottomOfHole: Single dispid 31;
    property TraverseAtRPlane: WordBool dispid 32;
    property HoleDepthIsShoulder: WordBool dispid 33;
    property DwellTime: Single dispid 34;
    property PeckDistance: Single dispid 35;
    property DrillFeed: Single dispid 36;
    property ThreadPitch: Single dispid 37;
    property GivenHoleDiameter: Double dispid 38;
    property SideAngle: Single dispid 39;
    property TopRadius: Single dispid 40;
    property BottomRadius: Single dispid 41;
    property SlopeMaxError: Single dispid 42;
    property MaxDepthPerCut: Single dispid 43;
    property Sides: AcamSides dispid 44;
    property PocketType: AcamPocketType dispid 45;
    property FinalPassIsland: AcamFinalPass dispid 46;
    property StartCutting: AcamStartPocket dispid 47;
    property Attribute[const Index: WideString]: OleVariant dispid 1003;
    function RoughFinish: IPaths; dispid 48;
    function DrillTap: IPaths; dispid 49;
    procedure SetSideProfile(const Path: IPath; RefPtX: Double; RefPtY: Double); dispid 50;
    function Pocket: IPaths; dispid 51;
    function ManualToolPath(StartX: Double; StartY: Double; StartZ: Double): IMillManualToolPath; dispid 52;
    property EngraveType: AcamEngraveType dispid 53;
    property EngraveCornerAngleLimit: Single dispid 54;
    property ChordError: Single dispid 55;
    property StepLength: Single dispid 56;
    function Engrave: IPaths; dispid 57;
    property DepthOfCut: Single dispid 58;
    property FeedDownDistance: Single dispid 59;
    property ToolAngleType: AcamToolAngleType dispid 60;
    property ToolAngle: Double dispid 61;
    property PolylineToolSide: AcamToolSide dispid 62;
    function CutPolylines: IPaths; dispid 63;
    property DrillGlobalLinear: WordBool dispid 64;
    property RetractPartial: WordBool dispid 65;
    function MachineSurfaces: IPaths; dispid 66;
    property SurfaceMCAction: AcamSurfaceMCAction dispid 67;
    procedure SetSurfaceMCPoints(X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                                 Z2: Double); dispid 68;
    property SurfaceMCAxisType: AcamAxis dispid 69;
    property SurfaceMCSideToolAxis: AcamSideToolAxis writeonly dispid 70;
    property SurfaceMCSideCheckFoulAtEdge: WordBool writeonly dispid 71;
    procedure SetSurfaceMCBoundary(const Paths: IPaths); dispid 72;
    property SurfaceMCMethod: AcamSurfaceMCMethod dispid 73;
    property CuspHeight: Single dispid 74;
    property StartAngle: Double dispid 75;
    property EndAngle: Double dispid 76;
    property StepAngle: Double dispid 77;
    property FacetToleranceMultiplier: Double dispid 78;
    property SurfaceMCCW: WordBool dispid 79;
    property SurfaceMC5AxisAngle: Double writeonly dispid 80;
    property CheckFoulCurrentSurface: WordBool writeonly dispid 81;
    property CheckFoulOtherMachinedSurfaces: WordBool writeonly dispid 82;
    property SurfaceMCRoughingUsePreviousMachining: WordBool writeonly dispid 83;
    procedure SetSurfaceMCIntersectionData(const Surface1: ISurface; const Surface2: ISurface; 
                                           X1: Double; Y1: Double; Z1: Double; X2: Double; 
                                           Y2: Double; Z2: Double); dispid 84;
    property SurfaceMCZOrder: AcamSurfaceMCZOrder dispid 85;
    property SurfaceRestMCType: AcamRestMCType writeonly dispid 86;
    property InnerRadius: Double dispid 87;
    property OuterRadius: Double dispid 88;
    property SurfaceMillingType: AcamSurfaceMillingType dispid 89;
    property NoUpdate: WordBool dispid 90;
    property ToolVectorX: Single dispid 91;
    property ToolVectorY: Single dispid 92;
    property ToolVectorZ: Single dispid 93;
    property RotationAngle: Double dispid 94;
    property TiltAngle: Double dispid 95;
    property EndFaceMethod: AcamEndFaceMethod dispid 96;
    function GetAttributeCount: Integer; dispid 97;
    function GetAttributeName(Index: Integer): WideString; dispid 98;
    procedure SetWorkAreaForYAxis(const Path: IPath); dispid 99;
    procedure RotateYAxisWorkArea(Angle: Double); dispid 100;
    procedure SetSurfaceDriveCurve(const Path: IPath); dispid 101;
    procedure DeleteAttribute(const Index: WideString); dispid 102;
    property PocketOrder: AcamPocketOrder dispid 103;
    procedure CalculateFeedsAndSpeed(Drill: WordBool); dispid 104;
    property SurfaceMCOptimiseAngle: Double dispid 105;
    property SurfaceMCLeadAndLinks: WordBool dispid 106;
    property SurfaceMCLeadExtensionLength: Double dispid 107;
    property SurfaceMCLeadRampLength: Double dispid 108;
    property SurfaceMCLeadArcRadius: Double dispid 109;
    property SurfaceMCLeadRampAngle: Double dispid 110;
    property SurfaceMCLeadSmoothLinks: WordBool dispid 111;
    property SurfaceMCUpperZ: Double dispid 112;
    property SurfaceMCLowerZ: Double dispid 113;
    property ProcessType2: AcamProcessType dispid 114;
    property SurfaceRestMCPrevToolDia: Double dispid 115;
    property EngraveCornerAngleMin: Single dispid 116;
    property AutoZ: WordBool dispid 117;
    property AutoZMaxDepthOfCut: Single dispid 118;
    property AutoZStockZ: Single dispid 119;
    property AutoZMinDepthOfCut: Single dispid 120;
    property AutoZRampAngle: Single dispid 121;
    property StockXY: Single dispid 122;
    property StockZ: Single dispid 123;
    function MachineSolid: IPaths; dispid 124;
    property HelicalInterpolation: WordBool dispid 125;
    property SurfaceMCToolCanUndercut: WordBool dispid 126;
    property SurfaceMCCutInnerSurfaces: WordBool dispid 127;
    property SurfaceMCUseFlatAreas: WordBool dispid 128;
    procedure SetStlOrSolidAsMaterial; dispid 129;
    property SideTiltAngle: Double dispid 130;
    property DirectionAngle: Double dispid 131;
    property AutoZRapidLevelIsAbsolute: WordBool dispid 132;
    property OpSequenceNo: Integer readonly dispid 133;
    property OpGroup: Integer dispid 134;
    property RoughFinishUsePreviousMachining: WordBool dispid 135;
    property PocketUsePreviousMachining: WordBool dispid 136;
    property RoughFinishPreMCOverlap: Single dispid 137;
    function Saw: IPaths; dispid 138;
    property SawInternalCorners: AcamSawCornerType dispid 139;
    property SawExternalCorners: AcamSawCornerType dispid 140;
    property SawHeadPosition: AcamSawHeadPosition dispid 141;
    property SawInternalCornerDistance: Double dispid 142;
    property SawExternalCornerDistance: Double dispid 143;
    property SawAngle: Double dispid 144;
    property SawResetElementAngles: WordBool writeonly dispid 145;
    property OverlapOnOpenElements: Double dispid 146;
    property SpindleCW: WordBool readonly dispid 147;
    property SawIncludeArcs: WordBool dispid 148;
    property SawMinimumArcRadius: Double dispid 149;
    property SawOpenEnds: AcamSawCornerType dispid 150;
    property SawOpenEndsDistance: Double dispid 151;
    property MillDataMachiningEngine: IMillDataMachiningEngine readonly dispid 152;
    procedure SetAxis(X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; Z2: Double); dispid 153;
    property MaxToMin: WordBool dispid 154;
    property RoughFinishNumberOfCuts: Integer dispid 155;
    property WidthsOfCutSpecified: WordBool dispid 156;
    property WidthFirstCut: Single dispid 157;
    property WidthLastCut: Single dispid 158;
    property InitialStock: Single dispid 159;
    procedure SetSurfaceDriveCurves(const Path: IPaths); dispid 160;
    property SurfaceMCDriveCurveChordError: Single dispid 161;
    procedure AssociateGeometry(const Geo: IDispatch; Flag: Integer); dispid 162;
    procedure AssociateToolPaths(const Path: IPaths); dispid 163;
    procedure SetUpdateFunction(const FunctionName: WideString); dispid 164;
    procedure SetEditFunction(const FunctionName: WideString); dispid 165;
    property AttributeOp[const Index: WideString]: OleVariant dispid 166;
    procedure SetSelectForStyleFunction(const FunctionName: WideString); dispid 167;
    function GetGeometries: IAlphacamObjects; dispid 168;
    procedure SetBeforeAddGeometriesFunction(const FunctionName: WideString); dispid 169;
    procedure SetBeforeRemoveGeometryFunction(const FunctionName: WideString); dispid 170;
    procedure SetBeforeChangeToolFunction(const FunctionName: WideString); dispid 171;
    procedure SetBeforeMoveToOwnOpFunction(const FunctionName: WideString); dispid 172;
    function MachineSolidsAndSurfaces: IPaths; dispid 173;
    property LinkMethod: AcamLinkMethod dispid 174;
    property AutoZSetStockToUpperLevel: WordBool dispid 175;
    property UseLocalOrdering: WordBool dispid 176;
    procedure RemoveGeometry(const Geo: IDispatch; Type_: AcamAssociateType); dispid 177;
    procedure AddGeometry(const Geo: IDispatch; Type_: AcamAssociateType); dispid 178;
    property CheckFoulNonMachinedSurfacesOrSolids: WordBool dispid 179;
    property PolylineMcComp: WordBool dispid 180;
    property IsDrilling: WordBool readonly dispid 181;
    property ChamferDepth: Single dispid 182;
    property DrillLocalLinear: WordBool dispid 183;
    function GetMaterials: IAlphacamObjects; dispid 184;
    function GetLeadData: ILeadData; dispid 185;
    procedure SetLeadData(const LD: ILeadData); dispid 186;
    function GetLeadData3D: ILeadData3D; dispid 187;
    procedure SetLeadData3D(const LD: ILeadData3D); dispid 188;
    procedure ProgramStop; dispid 189;
    property WheelCutData: IWheelCutData readonly dispid 190;
    property BottomToTop: WordBool dispid 191;
    property Cut2GeosData: ICut2GeosData readonly dispid 192;
    property InitialDepthOfCut: Single dispid 193;
    property WheelCutSurfaceData: IWheelCutSurfaceData readonly dispid 194;
    property AddInName: WideString readonly dispid 195;
    procedure SetBitmap(const BmpFileName: WideString); dispid 196;
    property AddInCLSAccessCode: Integer dispid 197;
    function GetTagData: ITagData; dispid 198;
    procedure SetTagData(const TD: ITagData); dispid 199;
    function GetGeoLayer: WideString; dispid 200;
    procedure DeleteAttributeOp(const Index: WideString); dispid 201;
    property AutoBreakOutCut: WordBool dispid 202;
    property AutoBreakOutCutLength: Double dispid 203;
    property DrillAutoZBlindHoles: AcamDrillAutoZBlindHoles dispid 204;
    property DrillAutoZThroughHoles: AcamDrillAutoZThroughHoles dispid 205;
    property PolylineTangencyTolerance: Double dispid 206;
    property SpeedType: AcamLatheSpeed dispid 207;
    property FeedType: AcamLatheFeed dispid 208;
    function CreateDummyOperation(const OpName: WideString): IPath; dispid 209;
    procedure SetParentOperation(const ToolPathInParentOp: IPath; HideToolPaths: WordBool); dispid 210;
    property AutoMCBoundaries: WordBool dispid 211;
    property AutoKeepMCBoundaries: WordBool dispid 212;
    procedure GetTargetPosition(out X: Double; out Y: Double; out Z: Double); dispid 213;
    procedure SetTargetPosition(X: Double; Y: Double; Z: Double); dispid 214;
    procedure MoveMaterial; dispid 215;
    procedure GetTargetRelativePosition(out X: Double; out Y: Double; out Z: Double); dispid 216;
    procedure SetTargetRelativePosition(X: Double; Y: Double; Z: Double); dispid 217;
    property SolidFaceTrackBottomZLevel: WordBool dispid 218;
    property SolidFaceGlobalLinearNC: WordBool dispid 219;
    property SolidFacePerpToLowerEdge: WordBool dispid 220;
    property SolidFaceZTolerance: Double dispid 221;
    property SolidFaceStartPointInside: AcamStartPoint dispid 222;
    property SolidFaceStartPointOutside: AcamStartPoint dispid 223;
    property SolidFaceCutDirection: AcamCutDirection dispid 224;
    property JetMCProgrammingLevel: Double dispid 225;
    property JetMCSimulationLength: Double dispid 226;
    property JetMCStandOffDistance: Double dispid 227;
    function JetMCProfiling: IPaths; dispid 228;
    function JetMCClearArea: IPaths; dispid 229;
    function JetMCCutHoles: IPaths; dispid 230;
    function Polish: IPaths; dispid 231;
    property PolishStyle: AcamPolishStyle dispid 232;
    property PolishStepOver: Double dispid 233;
    property PolishToolOverlap: Double dispid 234;
    property PolishEllipseH1: Double dispid 235;
    property PolishEllipseH2: Double dispid 236;
    property PolishCircleDiameter: Double dispid 237;
    property PolishApproachPitch: Double dispid 238;
    property PolishBoundariesOnly: WordBool dispid 239;
    property SolidFaceCombineOpenEndedFaces: WordBool dispid 240;
    property SolidFaceTrimToAvoidCollisions: WordBool dispid 241;
    property SolidFaceAdditionalTrimAmount: Double dispid 242;
    property DrillAlong2DLineBottomAtLineEnd: WordBool dispid 243;
    property DrillAlong2DLineHoleCenterZShift: Double dispid 244;
    property AutoZEqualCuts: WordBool dispid 245;
    property SawPivotAtFullDepth: WordBool dispid 246;
    property SawInternalArcs: WordBool dispid 247;
    property SawInternalArcTilt: AcamSawInternalArcTilt dispid 248;
    property SawInternalArcTiltAdjustment: Double dispid 249;
    property SawScratchCut: WordBool dispid 250;
    property SawScratchCutDepth: Double dispid 251;
    property SawScratchCutFirstDirection: AcamSawScratchCutFirstDirection dispid 252;
    property SawMinToolPathLength: Double dispid 253;
    property SawMinGeometryLength: Double dispid 254;
    property SawFoulAvoidance: AcamSawFoulAvoidance dispid 255;
    procedure SetSawFoulAvoidanceGeometry(const Paths: IPaths); dispid 256;
    property SawPlungeType: AcamSawPlungeType dispid 257;
    property SawPlungeCutDepth: Double dispid 258;
  end;

// *********************************************************************//
// Interface: IMillManualToolPath
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {B8038580-A9A6-11D2-9919-00104B4AF281}
// *********************************************************************//
  IMillManualToolPath = interface(IDispatch)
    ['{B8038580-A9A6-11D2-9919-00104B4AF281}']
    procedure Add2DLine(X: Double; Y: Double); safecall;
    procedure Add3DLine(X: Double; Y: Double; Z: Double); safecall;
    procedure Add2DRapid(X: Double; Y: Double); safecall;
    procedure Add3DRapid(X: Double; Y: Double; Z: Double); safecall;
    procedure Add2DArcPointRadius(X: Double; Y: Double; Radius: Double; CW: WordBool; 
                                  Over180: WordBool); safecall;
    procedure Add3DArcPointRadius(X: Double; Y: Double; Z: Double; Radius: Double; CW: WordBool; 
                                  Over180: WordBool); safecall;
    procedure Add2DArc2Point(X2: Double; Y2: Double; X3: Double; Y3: Double); safecall;
    procedure Add3DArc2Point(X2: Double; Y2: Double; X3: Double; Y3: Double; Z3: Double); safecall;
    procedure Add2DTanArcPoint(X: Double; Y: Double); safecall;
    procedure Add3DTanArcPoint(X: Double; Y: Double; Z: Double); safecall;
    procedure Add2DArcPointCenter(X: Double; Y: Double; XCen: Double; YCen: Double; CW: WordBool); safecall;
    procedure Add3DArcPointCenter(X: Double; Y: Double; Z: Double; XCen: Double; YCen: Double; 
                                  CW: WordBool); safecall;
    procedure Add2DArcCenterIncludedAngle(XCen: Double; YCen: Double; Angle: Double); safecall;
    procedure Add3DArcCenterIncludedAngle(XCen: Double; YCen: Double; Angle: Double; EndZ: Double); safecall;
    function Finish: IPaths; safecall;
    procedure Add3DLineAndToolVector(X: Double; Y: Double; Z: Double; XVector: Double; 
                                     YVector: Double; ZVector: Double); safecall;
    procedure SetStartToolVector(XVector: Double; YVector: Double; ZVector: Double); safecall;
    procedure Add3DRapidAndToolVector(X: Double; Y: Double; Z: Double; XVector: Double; 
                                      YVector: Double; ZVector: Double); safecall;
    procedure Add3DArcPointRadiusAndToolVector(X: Double; Y: Double; Z: Double; Radius: Double; 
                                               CW: WordBool; Over180: WordBool; XVector: Double; 
                                               YVector: Double; ZVector: Double); safecall;
    procedure Add3DArc2PointAndToolVector(X2: Double; Y2: Double; X3: Double; Y3: Double; 
                                          Z3: Double; XVector: Double; YVector: Double; 
                                          ZVector: Double); safecall;
    procedure Add3DArcPointCenterAndToolVector(X: Double; Y: Double; Z: Double; XCen: Double; 
                                               YCen: Double; CW: WordBool; XVector: Double; 
                                               YVector: Double; ZVector: Double); safecall;
    procedure Add3DArcCenterIncludedAngleAndToolVector(XCen: Double; YCen: Double; Angle: Double; 
                                                       EndZ: Double; XVector: Double; 
                                                       YVector: Double; ZVector: Double); safecall;
    procedure Add3DTanArcPointAndToolVector(X: Double; Y: Double; Z: Double; XVector: Double; 
                                            YVector: Double; ZVector: Double); safecall;
    procedure SetAttributeForNextElement(const Index: WideString; newVal: OleVariant); safecall;
  end;

// *********************************************************************//
// DispIntf:  IMillManualToolPathDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {B8038580-A9A6-11D2-9919-00104B4AF281}
// *********************************************************************//
  IMillManualToolPathDisp = dispinterface
    ['{B8038580-A9A6-11D2-9919-00104B4AF281}']
    procedure Add2DLine(X: Double; Y: Double); dispid 1;
    procedure Add3DLine(X: Double; Y: Double; Z: Double); dispid 2;
    procedure Add2DRapid(X: Double; Y: Double); dispid 3;
    procedure Add3DRapid(X: Double; Y: Double; Z: Double); dispid 4;
    procedure Add2DArcPointRadius(X: Double; Y: Double; Radius: Double; CW: WordBool; 
                                  Over180: WordBool); dispid 5;
    procedure Add3DArcPointRadius(X: Double; Y: Double; Z: Double; Radius: Double; CW: WordBool; 
                                  Over180: WordBool); dispid 6;
    procedure Add2DArc2Point(X2: Double; Y2: Double; X3: Double; Y3: Double); dispid 7;
    procedure Add3DArc2Point(X2: Double; Y2: Double; X3: Double; Y3: Double; Z3: Double); dispid 8;
    procedure Add2DTanArcPoint(X: Double; Y: Double); dispid 9;
    procedure Add3DTanArcPoint(X: Double; Y: Double; Z: Double); dispid 10;
    procedure Add2DArcPointCenter(X: Double; Y: Double; XCen: Double; YCen: Double; CW: WordBool); dispid 11;
    procedure Add3DArcPointCenter(X: Double; Y: Double; Z: Double; XCen: Double; YCen: Double; 
                                  CW: WordBool); dispid 12;
    procedure Add2DArcCenterIncludedAngle(XCen: Double; YCen: Double; Angle: Double); dispid 13;
    procedure Add3DArcCenterIncludedAngle(XCen: Double; YCen: Double; Angle: Double; EndZ: Double); dispid 14;
    function Finish: IPaths; dispid 15;
    procedure Add3DLineAndToolVector(X: Double; Y: Double; Z: Double; XVector: Double; 
                                     YVector: Double; ZVector: Double); dispid 16;
    procedure SetStartToolVector(XVector: Double; YVector: Double; ZVector: Double); dispid 17;
    procedure Add3DRapidAndToolVector(X: Double; Y: Double; Z: Double; XVector: Double; 
                                      YVector: Double; ZVector: Double); dispid 18;
    procedure Add3DArcPointRadiusAndToolVector(X: Double; Y: Double; Z: Double; Radius: Double; 
                                               CW: WordBool; Over180: WordBool; XVector: Double; 
                                               YVector: Double; ZVector: Double); dispid 19;
    procedure Add3DArc2PointAndToolVector(X2: Double; Y2: Double; X3: Double; Y3: Double; 
                                          Z3: Double; XVector: Double; YVector: Double; 
                                          ZVector: Double); dispid 20;
    procedure Add3DArcPointCenterAndToolVector(X: Double; Y: Double; Z: Double; XCen: Double; 
                                               YCen: Double; CW: WordBool; XVector: Double; 
                                               YVector: Double; ZVector: Double); dispid 21;
    procedure Add3DArcCenterIncludedAngleAndToolVector(XCen: Double; YCen: Double; Angle: Double; 
                                                       EndZ: Double; XVector: Double; 
                                                       YVector: Double; ZVector: Double); dispid 22;
    procedure Add3DTanArcPointAndToolVector(X: Double; Y: Double; Z: Double; XVector: Double; 
                                            YVector: Double; ZVector: Double); dispid 23;
    procedure SetAttributeForNextElement(const Index: WideString; newVal: OleVariant); dispid 24;
  end;

// *********************************************************************//
// Interface: IMillDataMachiningEngine
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {DF9A9D84-4082-430E-96E5-BDCEB237AADC}
// *********************************************************************//
  IMillDataMachiningEngine = interface(IDispatch)
    ['{DF9A9D84-4082-430E-96E5-BDCEB237AADC}']
    function Get_ApproachType: AcamMEApproachType; safecall;
    procedure Set_ApproachType(pVal: AcamMEApproachType); safecall;
    function Get_MillType: AcamMillType; safecall;
    procedure Set_MillType(pVal: AcamMillType); safecall;
    function Get_LinkMethod: AcamMELinkMethod; safecall;
    procedure Set_LinkMethod(pVal: AcamMELinkMethod); safecall;
    function Get_LinkType: AcamMELinkType; safecall;
    procedure Set_LinkType(pVal: AcamMELinkType); safecall;
    function Get_IntermediateWidthOfCut: Double; safecall;
    procedure Set_IntermediateWidthOfCut(pVal: Double); safecall;
    function Get_IntermediateMaxDepthPerCut: Double; safecall;
    procedure Set_IntermediateMaxDepthPerCut(pVal: Double); safecall;
    function Get_IntermediatePercentageFeed: Double; safecall;
    procedure Set_IntermediatePercentageFeed(pVal: Double); safecall;
    function Get_MaxPlungeDepth: Double; safecall;
    procedure Set_MaxPlungeDepth(pVal: Double); safecall;
    function Get_XYStandOff: Double; safecall;
    procedure Set_XYStandOff(pVal: Double); safecall;
    function Get_MinimumRadius: Double; safecall;
    procedure Set_MinimumRadius(pVal: Double); safecall;
    function Get_WidthOfCutCleanUp: Double; safecall;
    procedure Set_WidthOfCutCleanUp(pVal: Double); safecall;
    function Get_CentreCuttingTool: WordBool; safecall;
    procedure Set_CentreCuttingTool(pVal: WordBool); safecall;
    function Get_CloseOpenPockets: WordBool; safecall;
    procedure Set_CloseOpenPockets(pVal: WordBool); safecall;
    function Get_AvoidRollover: WordBool; safecall;
    procedure Set_AvoidRollover(pVal: WordBool); safecall;
    function Get_FeedWhenPlunging: WordBool; safecall;
    procedure Set_FeedWhenPlunging(pVal: WordBool); safecall;
    function Get_HighSpeedCornering: WordBool; safecall;
    procedure Set_HighSpeedCornering(pVal: WordBool); safecall;
    function Get_Trochoidal: WordBool; safecall;
    procedure Set_Trochoidal(pVal: WordBool); safecall;
    function MachineSurfaces: IPaths; safecall;
    function MachineSolid: IPaths; safecall;
    function Get_RampAngle: Double; safecall;
    procedure Set_RampAngle(pVal: Double); safecall;
    procedure StartDrillPoints; safecall;
    procedure AddDrillPoint(X: Double; Y: Double; Z: Double); safecall;
    function Pocket: IPaths; safecall;
    function Get_CornerType: AcamMECornerType; safecall;
    procedure Set_CornerType(pVal: AcamMECornerType); safecall;
    function MachineSolidsAndSurfaces: IPaths; safecall;
    function Get_WaveformRoughing: WordBool; safecall;
    procedure Set_WaveformRoughing(pVal: WordBool); safecall;
    function Get_SmoothingRadius: Double; safecall;
    procedure Set_SmoothingRadius(pVal: Double); safecall;
    function Get_HighFeedOnBackPasses: WordBool; safecall;
    procedure Set_HighFeedOnBackPasses(pVal: WordBool); safecall;
    function Get_BackPassRetract: Double; safecall;
    procedure Set_BackPassRetract(pVal: Double); safecall;
    function Get_AdaptiveFeedrate: WordBool; safecall;
    procedure Set_AdaptiveFeedrate(pVal: WordBool); safecall;
    function Get_MinFeedrate: Double; safecall;
    procedure Set_MinFeedrate(pVal: Double); safecall;
    function Get_MaxFeedrate: Double; safecall;
    procedure Set_MaxFeedrate(pVal: Double); safecall;
    function Get_FeedrateIncrement: Double; safecall;
    procedure Set_FeedrateIncrement(pVal: Double); safecall;
    procedure SetMaterials(const Materials: IAlphacamObjects); safecall;
    procedure MachineSurfacesBackground; safecall;
    procedure MachineSolidBackground; safecall;
    procedure MachineSolidsAndSurfacesBackground; safecall;
    function Get_FinishingStrategy: AcamMachiningEngineStrategy; safecall;
    procedure Set_FinishingStrategy(pVal: AcamMachiningEngineStrategy); safecall;
    function Get_ConnectAircutLength: Double; safecall;
    procedure Set_ConnectAircutLength(pVal: Double); safecall;
    function Get_ClipToDepth: WordBool; safecall;
    procedure Set_ClipToDepth(pVal: WordBool); safecall;
    function Get_StepDirection: AcamStepDirection; safecall;
    procedure Set_StepDirection(pVal: AcamStepDirection); safecall;
    function Get_ContactAngleMin: Double; safecall;
    procedure Set_ContactAngleMin(pVal: Double); safecall;
    function Get_ContactAngleMax: Double; safecall;
    procedure Set_ContactAngleMax(pVal: Double); safecall;
    function Get_ExcludeFlatAreas: WordBool; safecall;
    procedure Set_ExcludeFlatAreas(pVal: WordBool); safecall;
    function Get_IgnoreExternalEdges: WordBool; safecall;
    procedure Set_IgnoreExternalEdges(pVal: WordBool); safecall;
    function Get_PerpendicularLace: AcamPerpendicularLace; safecall;
    procedure Set_PerpendicularLace(pVal: AcamPerpendicularLace); safecall;
    function Get_UpDownMill: AcamUpDownStrategy; safecall;
    procedure Set_UpDownMill(pVal: AcamUpDownStrategy); safecall;
    function Get_FinishCorners: AcamFinishCorners; safecall;
    procedure Set_FinishCorners(pVal: AcamFinishCorners); safecall;
    function Get_PerpendicularLaceContactAngle: Double; safecall;
    procedure Set_PerpendicularLaceContactAngle(pVal: Double); safecall;
    function Get_FilterAngle: Double; safecall;
    procedure Set_FilterAngle(pVal: Double); safecall;
    function Get_LoopRadius: Double; safecall;
    procedure Set_LoopRadius(pVal: Double); safecall;
    function Get_Helical: WordBool; safecall;
    procedure Set_Helical(pVal: WordBool); safecall;
    function Get_PrismaticGeometry: WordBool; safecall;
    procedure Set_PrismaticGeometry(pVal: WordBool); safecall;
    function Get_FinishShallowAreasMillType: AcamMillType; safecall;
    procedure Set_FinishShallowAreasMillType(pVal: AcamMillType); safecall;
    function Get_FinishShallowAreas: AcamFinishShallowAreas; safecall;
    procedure Set_FinishShallowAreas(pVal: AcamFinishShallowAreas); safecall;
    function Get_FinishShallowAreasXYStep: Double; safecall;
    procedure Set_FinishShallowAreasXYStep(pVal: Double); safecall;
    procedure SetPreviousTool(const Tool: IMillTool); safecall;
    procedure FindPreviousTool; safecall;
    function Get_NumberOfPasses: Integer; safecall;
    procedure Set_NumberOfPasses(pVal: Integer); safecall;
    function Get_UseGuideCurves: WordBool; safecall;
    procedure Set_UseGuideCurves(pVal: WordBool); safecall;
    function Get_FlatlandStrategy: AcamFlatlandStrategy; safecall;
    procedure Set_FlatlandStrategy(pVal: AcamFlatlandStrategy); safecall;
    function Get_ContactAngle: Double; safecall;
    procedure Set_ContactAngle(pVal: Double); safecall;
    function Get_PencilDownMill: WordBool; safecall;
    procedure Set_PencilDownMill(pVal: WordBool); safecall;
    function Get_DownMillAngle: Double; safecall;
    procedure Set_DownMillAngle(pVal: Double); safecall;
    procedure SetContainment(const Paths: IPaths); safecall;
    function Get_UseAutoUpdateMaterial: WordBool; safecall;
    procedure Set_UseAutoUpdateMaterial(pVal: WordBool); safecall;
    function Get_MinHelicalApproachDiameter: Double; safecall;
    procedure Set_MinHelicalApproachDiameter(pVal: Double); safecall;
    function Get_MaxHelicalApproachDiameter: Double; safecall;
    procedure Set_MaxHelicalApproachDiameter(pVal: Double); safecall;
    function Get_StartOutside: WordBool; safecall;
    procedure Set_StartOutside(pVal: WordBool); safecall;
    function Get_SimpleFinishPass: WordBool; safecall;
    procedure Set_SimpleFinishPass(pVal: WordBool); safecall;
    function Get_SimpleFinishPassComp: AcamComp; safecall;
    procedure Set_SimpleFinishPassComp(pVal: AcamComp); safecall;
    function Get_SimpleFinishPassCompOnRapid: WordBool; safecall;
    procedure Set_SimpleFinishPassCompOnRapid(pVal: WordBool); safecall;
    function Get_WidthFinishPass: Double; safecall;
    procedure Set_WidthFinishPass(pVal: Double); safecall;
    property ApproachType: AcamMEApproachType read Get_ApproachType write Set_ApproachType;
    property MillType: AcamMillType read Get_MillType write Set_MillType;
    property LinkMethod: AcamMELinkMethod read Get_LinkMethod write Set_LinkMethod;
    property LinkType: AcamMELinkType read Get_LinkType write Set_LinkType;
    property IntermediateWidthOfCut: Double read Get_IntermediateWidthOfCut write Set_IntermediateWidthOfCut;
    property IntermediateMaxDepthPerCut: Double read Get_IntermediateMaxDepthPerCut write Set_IntermediateMaxDepthPerCut;
    property IntermediatePercentageFeed: Double read Get_IntermediatePercentageFeed write Set_IntermediatePercentageFeed;
    property MaxPlungeDepth: Double read Get_MaxPlungeDepth write Set_MaxPlungeDepth;
    property XYStandOff: Double read Get_XYStandOff write Set_XYStandOff;
    property MinimumRadius: Double read Get_MinimumRadius write Set_MinimumRadius;
    property WidthOfCutCleanUp: Double read Get_WidthOfCutCleanUp write Set_WidthOfCutCleanUp;
    property CentreCuttingTool: WordBool read Get_CentreCuttingTool write Set_CentreCuttingTool;
    property CloseOpenPockets: WordBool read Get_CloseOpenPockets write Set_CloseOpenPockets;
    property AvoidRollover: WordBool read Get_AvoidRollover write Set_AvoidRollover;
    property FeedWhenPlunging: WordBool read Get_FeedWhenPlunging write Set_FeedWhenPlunging;
    property HighSpeedCornering: WordBool read Get_HighSpeedCornering write Set_HighSpeedCornering;
    property Trochoidal: WordBool read Get_Trochoidal write Set_Trochoidal;
    property RampAngle: Double read Get_RampAngle write Set_RampAngle;
    property CornerType: AcamMECornerType read Get_CornerType write Set_CornerType;
    property WaveformRoughing: WordBool read Get_WaveformRoughing write Set_WaveformRoughing;
    property SmoothingRadius: Double read Get_SmoothingRadius write Set_SmoothingRadius;
    property HighFeedOnBackPasses: WordBool read Get_HighFeedOnBackPasses write Set_HighFeedOnBackPasses;
    property BackPassRetract: Double read Get_BackPassRetract write Set_BackPassRetract;
    property AdaptiveFeedrate: WordBool read Get_AdaptiveFeedrate write Set_AdaptiveFeedrate;
    property MinFeedrate: Double read Get_MinFeedrate write Set_MinFeedrate;
    property MaxFeedrate: Double read Get_MaxFeedrate write Set_MaxFeedrate;
    property FeedrateIncrement: Double read Get_FeedrateIncrement write Set_FeedrateIncrement;
    property FinishingStrategy: AcamMachiningEngineStrategy read Get_FinishingStrategy write Set_FinishingStrategy;
    property ConnectAircutLength: Double read Get_ConnectAircutLength write Set_ConnectAircutLength;
    property ClipToDepth: WordBool read Get_ClipToDepth write Set_ClipToDepth;
    property StepDirection: AcamStepDirection read Get_StepDirection write Set_StepDirection;
    property ContactAngleMin: Double read Get_ContactAngleMin write Set_ContactAngleMin;
    property ContactAngleMax: Double read Get_ContactAngleMax write Set_ContactAngleMax;
    property ExcludeFlatAreas: WordBool read Get_ExcludeFlatAreas write Set_ExcludeFlatAreas;
    property IgnoreExternalEdges: WordBool read Get_IgnoreExternalEdges write Set_IgnoreExternalEdges;
    property PerpendicularLace: AcamPerpendicularLace read Get_PerpendicularLace write Set_PerpendicularLace;
    property UpDownMill: AcamUpDownStrategy read Get_UpDownMill write Set_UpDownMill;
    property FinishCorners: AcamFinishCorners read Get_FinishCorners write Set_FinishCorners;
    property PerpendicularLaceContactAngle: Double read Get_PerpendicularLaceContactAngle write Set_PerpendicularLaceContactAngle;
    property FilterAngle: Double read Get_FilterAngle write Set_FilterAngle;
    property LoopRadius: Double read Get_LoopRadius write Set_LoopRadius;
    property Helical: WordBool read Get_Helical write Set_Helical;
    property PrismaticGeometry: WordBool read Get_PrismaticGeometry write Set_PrismaticGeometry;
    property FinishShallowAreasMillType: AcamMillType read Get_FinishShallowAreasMillType write Set_FinishShallowAreasMillType;
    property FinishShallowAreas: AcamFinishShallowAreas read Get_FinishShallowAreas write Set_FinishShallowAreas;
    property FinishShallowAreasXYStep: Double read Get_FinishShallowAreasXYStep write Set_FinishShallowAreasXYStep;
    property NumberOfPasses: Integer read Get_NumberOfPasses write Set_NumberOfPasses;
    property UseGuideCurves: WordBool read Get_UseGuideCurves write Set_UseGuideCurves;
    property FlatlandStrategy: AcamFlatlandStrategy read Get_FlatlandStrategy write Set_FlatlandStrategy;
    property ContactAngle: Double read Get_ContactAngle write Set_ContactAngle;
    property PencilDownMill: WordBool read Get_PencilDownMill write Set_PencilDownMill;
    property DownMillAngle: Double read Get_DownMillAngle write Set_DownMillAngle;
    property UseAutoUpdateMaterial: WordBool read Get_UseAutoUpdateMaterial write Set_UseAutoUpdateMaterial;
    property MinHelicalApproachDiameter: Double read Get_MinHelicalApproachDiameter write Set_MinHelicalApproachDiameter;
    property MaxHelicalApproachDiameter: Double read Get_MaxHelicalApproachDiameter write Set_MaxHelicalApproachDiameter;
    property StartOutside: WordBool read Get_StartOutside write Set_StartOutside;
    property SimpleFinishPass: WordBool read Get_SimpleFinishPass write Set_SimpleFinishPass;
    property SimpleFinishPassComp: AcamComp read Get_SimpleFinishPassComp write Set_SimpleFinishPassComp;
    property SimpleFinishPassCompOnRapid: WordBool read Get_SimpleFinishPassCompOnRapid write Set_SimpleFinishPassCompOnRapid;
    property WidthFinishPass: Double read Get_WidthFinishPass write Set_WidthFinishPass;
  end;

// *********************************************************************//
// DispIntf:  IMillDataMachiningEngineDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {DF9A9D84-4082-430E-96E5-BDCEB237AADC}
// *********************************************************************//
  IMillDataMachiningEngineDisp = dispinterface
    ['{DF9A9D84-4082-430E-96E5-BDCEB237AADC}']
    property ApproachType: AcamMEApproachType dispid 1;
    property MillType: AcamMillType dispid 2;
    property LinkMethod: AcamMELinkMethod dispid 3;
    property LinkType: AcamMELinkType dispid 4;
    property IntermediateWidthOfCut: Double dispid 5;
    property IntermediateMaxDepthPerCut: Double dispid 6;
    property IntermediatePercentageFeed: Double dispid 7;
    property MaxPlungeDepth: Double dispid 8;
    property XYStandOff: Double dispid 9;
    property MinimumRadius: Double dispid 10;
    property WidthOfCutCleanUp: Double dispid 11;
    property CentreCuttingTool: WordBool dispid 12;
    property CloseOpenPockets: WordBool dispid 13;
    property AvoidRollover: WordBool dispid 14;
    property FeedWhenPlunging: WordBool dispid 15;
    property HighSpeedCornering: WordBool dispid 16;
    property Trochoidal: WordBool dispid 17;
    function MachineSurfaces: IPaths; dispid 18;
    function MachineSolid: IPaths; dispid 19;
    property RampAngle: Double dispid 20;
    procedure StartDrillPoints; dispid 21;
    procedure AddDrillPoint(X: Double; Y: Double; Z: Double); dispid 22;
    function Pocket: IPaths; dispid 23;
    property CornerType: AcamMECornerType dispid 24;
    function MachineSolidsAndSurfaces: IPaths; dispid 25;
    property WaveformRoughing: WordBool dispid 26;
    property SmoothingRadius: Double dispid 27;
    property HighFeedOnBackPasses: WordBool dispid 28;
    property BackPassRetract: Double dispid 29;
    property AdaptiveFeedrate: WordBool dispid 30;
    property MinFeedrate: Double dispid 31;
    property MaxFeedrate: Double dispid 32;
    property FeedrateIncrement: Double dispid 33;
    procedure SetMaterials(const Materials: IAlphacamObjects); dispid 34;
    procedure MachineSurfacesBackground; dispid 35;
    procedure MachineSolidBackground; dispid 36;
    procedure MachineSolidsAndSurfacesBackground; dispid 37;
    property FinishingStrategy: AcamMachiningEngineStrategy dispid 38;
    property ConnectAircutLength: Double dispid 39;
    property ClipToDepth: WordBool dispid 40;
    property StepDirection: AcamStepDirection dispid 41;
    property ContactAngleMin: Double dispid 42;
    property ContactAngleMax: Double dispid 43;
    property ExcludeFlatAreas: WordBool dispid 44;
    property IgnoreExternalEdges: WordBool dispid 45;
    property PerpendicularLace: AcamPerpendicularLace dispid 46;
    property UpDownMill: AcamUpDownStrategy dispid 47;
    property FinishCorners: AcamFinishCorners dispid 48;
    property PerpendicularLaceContactAngle: Double dispid 49;
    property FilterAngle: Double dispid 50;
    property LoopRadius: Double dispid 51;
    property Helical: WordBool dispid 52;
    property PrismaticGeometry: WordBool dispid 53;
    property FinishShallowAreasMillType: AcamMillType dispid 54;
    property FinishShallowAreas: AcamFinishShallowAreas dispid 55;
    property FinishShallowAreasXYStep: Double dispid 56;
    procedure SetPreviousTool(const Tool: IMillTool); dispid 57;
    procedure FindPreviousTool; dispid 58;
    property NumberOfPasses: Integer dispid 59;
    property UseGuideCurves: WordBool dispid 60;
    property FlatlandStrategy: AcamFlatlandStrategy dispid 61;
    property ContactAngle: Double dispid 62;
    property PencilDownMill: WordBool dispid 63;
    property DownMillAngle: Double dispid 64;
    procedure SetContainment(const Paths: IPaths); dispid 65;
    property UseAutoUpdateMaterial: WordBool dispid 66;
    property MinHelicalApproachDiameter: Double dispid 67;
    property MaxHelicalApproachDiameter: Double dispid 68;
    property StartOutside: WordBool dispid 69;
    property SimpleFinishPass: WordBool dispid 70;
    property SimpleFinishPassComp: AcamComp dispid 71;
    property SimpleFinishPassCompOnRapid: WordBool dispid 72;
    property WidthFinishPass: Double dispid 73;
  end;

// *********************************************************************//
// Interface: IAlphacamObjects
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {A5461983-0C43-4A40-9C99-BCB65271294F}
// *********************************************************************//
  IAlphacamObjects = interface(IDispatch)
    ['{A5461983-0C43-4A40-9C99-BCB65271294F}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: Integer): IDispatch; safecall;
    function Get_Count: Integer; safecall;
    procedure Add(const Dispatch: IDispatch); safecall;
    procedure Remove(const Dispatch: IDispatch); safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
  end;

// *********************************************************************//
// DispIntf:  IAlphacamObjectsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {A5461983-0C43-4A40-9C99-BCB65271294F}
// *********************************************************************//
  IAlphacamObjectsDisp = dispinterface
    ['{A5461983-0C43-4A40-9C99-BCB65271294F}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: Integer): IDispatch; dispid 0;
    property Count: Integer readonly dispid 1;
    procedure Add(const Dispatch: IDispatch); dispid 2;
    procedure Remove(const Dispatch: IDispatch); dispid 3;
  end;

// *********************************************************************//
// Interface: ILeadData
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {C2B55B33-7079-4495-926A-4F1A7961C52A}
// *********************************************************************//
  ILeadData = interface(IDispatch)
    ['{C2B55B33-7079-4495-926A-4F1A7961C52A}']
    function Get_LeadIn: AcamLeadType; safecall;
    procedure Set_LeadIn(pVal: AcamLeadType); safecall;
    function Get_LeadOut: AcamLeadType; safecall;
    procedure Set_LeadOut(pVal: AcamLeadType); safecall;
    function Get_SlopeIn: WordBool; safecall;
    procedure Set_SlopeIn(pVal: WordBool); safecall;
    function Get_SlopeOut: WordBool; safecall;
    procedure Set_SlopeOut(pVal: WordBool); safecall;
    function Get_LineArcInTangential: WordBool; safecall;
    procedure Set_LineArcInTangential(pVal: WordBool); safecall;
    function Get_LineArcOutTangential: WordBool; safecall;
    procedure Set_LineArcOutTangential(pVal: WordBool); safecall;
    function Get_Method: AcamAutoLeadMethod; safecall;
    procedure Set_Method(pVal: AcamAutoLeadMethod); safecall;
    function Get_LengthIn: Single; safecall;
    procedure Set_LengthIn(pVal: Single); safecall;
    function Get_LengthOut: Single; safecall;
    procedure Set_LengthOut(pVal: Single); safecall;
    function Get_Radius: Single; safecall;
    procedure Set_Radius(pVal: Single); safecall;
    function Get_Angle: Single; safecall;
    procedure Set_Angle(pVal: Single); safecall;
    function Get_RadiusIn: Single; safecall;
    procedure Set_RadiusIn(pVal: Single); safecall;
    function Get_AngleIn: Single; safecall;
    procedure Set_AngleIn(pVal: Single); safecall;
    function Get_RadiusOut: Single; safecall;
    procedure Set_RadiusOut(pVal: Single); safecall;
    function Get_AngleOut: Single; safecall;
    procedure Set_AngleOut(pVal: Single); safecall;
    function Get_Overlap: Single; safecall;
    procedure Set_Overlap(pVal: Single); safecall;
    function Get_FeedrateModifierIn: Single; safecall;
    procedure Set_FeedrateModifierIn(pVal: Single); safecall;
    function Get_FeedrateModifierOut: Single; safecall;
    procedure Set_FeedrateModifierOut(pVal: Single); safecall;
    function ShowDialogBox: WordBool; safecall;
    function Get_AllowManual: WordBool; safecall;
    procedure Set_AllowManual(pVal: WordBool); safecall;
    function Get_UseRampAngleIn: WordBool; safecall;
    procedure Set_UseRampAngleIn(pVal: WordBool); safecall;
    function Get_UseRampAngleOut: WordBool; safecall;
    procedure Set_UseRampAngleOut(pVal: WordBool); safecall;
    function Get_RampAngleIn: Single; safecall;
    procedure Set_RampAngleIn(pVal: Single); safecall;
    function Get_RampAngleOut: Single; safecall;
    procedure Set_RampAngleOut(pVal: Single); safecall;
    function Get_ChordTolerance: Single; safecall;
    procedure Set_ChordTolerance(pVal: Single); safecall;
    procedure LoadDefaults; safecall;
    procedure SaveDefaults; safecall;
    procedure LoadDataFile(const FileName: WideString); safecall;
    procedure SaveDataFile(const FileName: WideString); safecall;
    function Get_UseCircleCentre: WordBool; safecall;
    procedure Set_UseCircleCentre(pVal: WordBool); safecall;
    property LeadIn: AcamLeadType read Get_LeadIn write Set_LeadIn;
    property LeadOut: AcamLeadType read Get_LeadOut write Set_LeadOut;
    property SlopeIn: WordBool read Get_SlopeIn write Set_SlopeIn;
    property SlopeOut: WordBool read Get_SlopeOut write Set_SlopeOut;
    property LineArcInTangential: WordBool read Get_LineArcInTangential write Set_LineArcInTangential;
    property LineArcOutTangential: WordBool read Get_LineArcOutTangential write Set_LineArcOutTangential;
    property Method: AcamAutoLeadMethod read Get_Method write Set_Method;
    property LengthIn: Single read Get_LengthIn write Set_LengthIn;
    property LengthOut: Single read Get_LengthOut write Set_LengthOut;
    property Radius: Single read Get_Radius write Set_Radius;
    property Angle: Single read Get_Angle write Set_Angle;
    property RadiusIn: Single read Get_RadiusIn write Set_RadiusIn;
    property AngleIn: Single read Get_AngleIn write Set_AngleIn;
    property RadiusOut: Single read Get_RadiusOut write Set_RadiusOut;
    property AngleOut: Single read Get_AngleOut write Set_AngleOut;
    property Overlap: Single read Get_Overlap write Set_Overlap;
    property FeedrateModifierIn: Single read Get_FeedrateModifierIn write Set_FeedrateModifierIn;
    property FeedrateModifierOut: Single read Get_FeedrateModifierOut write Set_FeedrateModifierOut;
    property AllowManual: WordBool read Get_AllowManual write Set_AllowManual;
    property UseRampAngleIn: WordBool read Get_UseRampAngleIn write Set_UseRampAngleIn;
    property UseRampAngleOut: WordBool read Get_UseRampAngleOut write Set_UseRampAngleOut;
    property RampAngleIn: Single read Get_RampAngleIn write Set_RampAngleIn;
    property RampAngleOut: Single read Get_RampAngleOut write Set_RampAngleOut;
    property ChordTolerance: Single read Get_ChordTolerance write Set_ChordTolerance;
    property UseCircleCentre: WordBool read Get_UseCircleCentre write Set_UseCircleCentre;
  end;

// *********************************************************************//
// DispIntf:  ILeadDataDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {C2B55B33-7079-4495-926A-4F1A7961C52A}
// *********************************************************************//
  ILeadDataDisp = dispinterface
    ['{C2B55B33-7079-4495-926A-4F1A7961C52A}']
    property LeadIn: AcamLeadType dispid 1;
    property LeadOut: AcamLeadType dispid 2;
    property SlopeIn: WordBool dispid 3;
    property SlopeOut: WordBool dispid 4;
    property LineArcInTangential: WordBool dispid 5;
    property LineArcOutTangential: WordBool dispid 6;
    property Method: AcamAutoLeadMethod dispid 7;
    property LengthIn: Single dispid 8;
    property LengthOut: Single dispid 9;
    property Radius: Single dispid 10;
    property Angle: Single dispid 11;
    property RadiusIn: Single dispid 12;
    property AngleIn: Single dispid 13;
    property RadiusOut: Single dispid 14;
    property AngleOut: Single dispid 15;
    property Overlap: Single dispid 16;
    property FeedrateModifierIn: Single dispid 17;
    property FeedrateModifierOut: Single dispid 18;
    function ShowDialogBox: WordBool; dispid 19;
    property AllowManual: WordBool dispid 20;
    property UseRampAngleIn: WordBool dispid 21;
    property UseRampAngleOut: WordBool dispid 22;
    property RampAngleIn: Single dispid 23;
    property RampAngleOut: Single dispid 24;
    property ChordTolerance: Single dispid 25;
    procedure LoadDefaults; dispid 26;
    procedure SaveDefaults; dispid 27;
    procedure LoadDataFile(const FileName: WideString); dispid 28;
    procedure SaveDataFile(const FileName: WideString); dispid 29;
    property UseCircleCentre: WordBool dispid 30;
  end;

// *********************************************************************//
// Interface: ILeadData3D
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {DD1DDF49-CBEF-4FBC-8E7E-28D8D700539C}
// *********************************************************************//
  ILeadData3D = interface(IDispatch)
    ['{DD1DDF49-CBEF-4FBC-8E7E-28D8D700539C}']
    function Get_LeadIn: AcamLeadType; safecall;
    procedure Set_LeadIn(pVal: AcamLeadType); safecall;
    function Get_LeadOut: AcamLeadType; safecall;
    procedure Set_LeadOut(pVal: AcamLeadType); safecall;
    function Get_SlopeIn: WordBool; safecall;
    procedure Set_SlopeIn(pVal: WordBool); safecall;
    function Get_SlopeOut: WordBool; safecall;
    procedure Set_SlopeOut(pVal: WordBool); safecall;
    function Get_LengthIn: Double; safecall;
    procedure Set_LengthIn(pVal: Double); safecall;
    function Get_LengthOut: Double; safecall;
    procedure Set_LengthOut(pVal: Double); safecall;
    function Get_RadiusIn: Double; safecall;
    procedure Set_RadiusIn(pVal: Double); safecall;
    function Get_AngleIn: Double; safecall;
    procedure Set_AngleIn(pVal: Double); safecall;
    function Get_RadiusOut: Double; safecall;
    procedure Set_RadiusOut(pVal: Double); safecall;
    function Get_AngleOut: Double; safecall;
    procedure Set_AngleOut(pVal: Double); safecall;
    function Get_Tolerance: Double; safecall;
    procedure Set_Tolerance(pVal: Double); safecall;
    function Get_Overlap: Double; safecall;
    procedure Set_Overlap(pVal: Double); safecall;
    function Get_FeedDownDistance: Double; safecall;
    procedure Set_FeedDownDistance(pVal: Double); safecall;
    function Get_FeedrateModifierIn: Single; safecall;
    procedure Set_FeedrateModifierIn(pVal: Single); safecall;
    function Get_FeedrateModifierOut: Single; safecall;
    procedure Set_FeedrateModifierOut(pVal: Single); safecall;
    function Get_SideIn: AcamLeadSide; safecall;
    procedure Set_SideIn(pVal: AcamLeadSide); safecall;
    function Get_SideOut: AcamLeadSide; safecall;
    procedure Set_SideOut(pVal: AcamLeadSide); safecall;
    function Get_ZSlopeIn: Double; safecall;
    procedure Set_ZSlopeIn(pVal: Double); safecall;
    function Get_ZSlopeOut: Double; safecall;
    procedure Set_ZSlopeOut(pVal: Double); safecall;
    function ShowDialogBox: WordBool; safecall;
    property LeadIn: AcamLeadType read Get_LeadIn write Set_LeadIn;
    property LeadOut: AcamLeadType read Get_LeadOut write Set_LeadOut;
    property SlopeIn: WordBool read Get_SlopeIn write Set_SlopeIn;
    property SlopeOut: WordBool read Get_SlopeOut write Set_SlopeOut;
    property LengthIn: Double read Get_LengthIn write Set_LengthIn;
    property LengthOut: Double read Get_LengthOut write Set_LengthOut;
    property RadiusIn: Double read Get_RadiusIn write Set_RadiusIn;
    property AngleIn: Double read Get_AngleIn write Set_AngleIn;
    property RadiusOut: Double read Get_RadiusOut write Set_RadiusOut;
    property AngleOut: Double read Get_AngleOut write Set_AngleOut;
    property Tolerance: Double read Get_Tolerance write Set_Tolerance;
    property Overlap: Double read Get_Overlap write Set_Overlap;
    property FeedDownDistance: Double read Get_FeedDownDistance write Set_FeedDownDistance;
    property FeedrateModifierIn: Single read Get_FeedrateModifierIn write Set_FeedrateModifierIn;
    property FeedrateModifierOut: Single read Get_FeedrateModifierOut write Set_FeedrateModifierOut;
    property SideIn: AcamLeadSide read Get_SideIn write Set_SideIn;
    property SideOut: AcamLeadSide read Get_SideOut write Set_SideOut;
    property ZSlopeIn: Double read Get_ZSlopeIn write Set_ZSlopeIn;
    property ZSlopeOut: Double read Get_ZSlopeOut write Set_ZSlopeOut;
  end;

// *********************************************************************//
// DispIntf:  ILeadData3DDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {DD1DDF49-CBEF-4FBC-8E7E-28D8D700539C}
// *********************************************************************//
  ILeadData3DDisp = dispinterface
    ['{DD1DDF49-CBEF-4FBC-8E7E-28D8D700539C}']
    property LeadIn: AcamLeadType dispid 1;
    property LeadOut: AcamLeadType dispid 2;
    property SlopeIn: WordBool dispid 3;
    property SlopeOut: WordBool dispid 4;
    property LengthIn: Double dispid 8;
    property LengthOut: Double dispid 9;
    property RadiusIn: Double dispid 12;
    property AngleIn: Double dispid 13;
    property RadiusOut: Double dispid 14;
    property AngleOut: Double dispid 15;
    property Tolerance: Double dispid 16;
    property Overlap: Double dispid 17;
    property FeedDownDistance: Double dispid 18;
    property FeedrateModifierIn: Single dispid 19;
    property FeedrateModifierOut: Single dispid 20;
    property SideIn: AcamLeadSide dispid 21;
    property SideOut: AcamLeadSide dispid 22;
    property ZSlopeIn: Double dispid 23;
    property ZSlopeOut: Double dispid 24;
    function ShowDialogBox: WordBool; dispid 25;
  end;

// *********************************************************************//
// Interface: IWheelCutData
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {15BB4321-E001-43DD-B90E-0EAD8496D824}
// *********************************************************************//
  IWheelCutData = interface(IDispatch)
    ['{15BB4321-E001-43DD-B90E-0EAD8496D824}']
    function Get_SafeXYDistance: Double; safecall;
    procedure Set_SafeXYDistance(pVal: Double); safecall;
    function Get_WidthOfFirstCut: Double; safecall;
    procedure Set_WidthOfFirstCut(pVal: Double); safecall;
    function Get_DepthOfCut: Double; safecall;
    procedure Set_DepthOfCut(pVal: Double); safecall;
    function Get_LeadLength: Double; safecall;
    procedure Set_LeadLength(pVal: Double); safecall;
    function Get_MaxErrorOnGeometry: Double; safecall;
    procedure Set_MaxErrorOnGeometry(pVal: Double); safecall;
    function Get_CleanerCutDepth: Double; safecall;
    procedure Set_CleanerCutDepth(pVal: Double); safecall;
    function Get_CleanerCutFeed: Double; safecall;
    procedure Set_CleanerCutFeed(pVal: Double); safecall;
    function Get_DistanceToStepAlongCurve: Double; safecall;
    procedure Set_DistanceToStepAlongCurve(pVal: Double); safecall;
    function Get_MaxErrorOnProfile: Double; safecall;
    procedure Set_MaxErrorOnProfile(pVal: Double); safecall;
    function Get_LeadInLength: Double; safecall;
    procedure Set_LeadInLength(pVal: Double); safecall;
    function Get_LeadOutLength: Double; safecall;
    procedure Set_LeadOutLength(pVal: Double); safecall;
    function Get_CutOrder: AcamWheelCutOrder; safecall;
    procedure Set_CutOrder(pVal: AcamWheelCutOrder); safecall;
    function Get_LeadInType: AcamWheelLeadType; safecall;
    procedure Set_LeadInType(pVal: AcamWheelLeadType); safecall;
    function Get_LeadOutType: AcamWheelLeadType; safecall;
    procedure Set_LeadOutType(pVal: AcamWheelLeadType); safecall;
    function Get_CutWithDiskSide: WordBool; safecall;
    procedure Set_CutWithDiskSide(pVal: WordBool); safecall;
    function Get_Bidirectional: WordBool; safecall;
    procedure Set_Bidirectional(pVal: WordBool); safecall;
    function Get_FinishPassOnly: WordBool; safecall;
    procedure Set_FinishPassOnly(pVal: WordBool); safecall;
    function Get_DiskCanCutAboveMaterialTop: WordBool; safecall;
    procedure Set_DiskCanCutAboveMaterialTop(pVal: WordBool); safecall;
    function Get_DiskCanCutBelowMaterialBottom: WordBool; safecall;
    procedure Set_DiskCanCutBelowMaterialBottom(pVal: WordBool); safecall;
    function Get_UseDirectRapid: WordBool; safecall;
    procedure Set_UseDirectRapid(pVal: WordBool); safecall;
    function Get_InitialStock: Double; safecall;
    procedure Set_InitialStock(pVal: Double); safecall;
    function Get_MultiplePasses: WordBool; safecall;
    procedure Set_MultiplePasses(pVal: WordBool); safecall;
    procedure SetSideProfile(const Path: IPath); safecall;
    procedure SetGeometry(const Path: IPath); safecall;
    function CutWithDisk: IPaths; safecall;
    function Get_Method: AcamWheelMethod; safecall;
    procedure Set_Method(pVal: AcamWheelMethod); safecall;
    function Get_ReverseGeometry: WordBool; safecall;
    procedure Set_ReverseGeometry(pVal: WordBool); safecall;
    function Get_ReverseProfile: WordBool; safecall;
    procedure Set_ReverseProfile(pVal: WordBool); safecall;
    function Get_ChangeGeometryToolSide: WordBool; safecall;
    procedure Set_ChangeGeometryToolSide(pVal: WordBool); safecall;
    function Get_AttachProfileAtStartPoint: WordBool; safecall;
    procedure Set_AttachProfileAtStartPoint(pVal: WordBool); safecall;
    function Get_FlipProfile: WordBool; safecall;
    procedure Set_FlipProfile(pVal: WordBool); safecall;
    function Get_IncludeExtraPassesAtWalls: WordBool; safecall;
    procedure Set_IncludeExtraPassesAtWalls(pVal: WordBool); safecall;
    function Get_ManageGuardAngle: AcamWheelManageGuardAngle; safecall;
    procedure Set_ManageGuardAngle(pVal: AcamWheelManageGuardAngle); safecall;
    function Get_ManageGuardAngleAxisX: Double; safecall;
    procedure Set_ManageGuardAngleAxisX(pVal: Double); safecall;
    function Get_ManageGuardAngleAxisY: Double; safecall;
    procedure Set_ManageGuardAngleAxisY(pVal: Double); safecall;
    function Get_LeadInAngle: Double; safecall;
    procedure Set_LeadInAngle(pVal: Double); safecall;
    function Get_LeadOutAngle: Double; safecall;
    procedure Set_LeadOutAngle(pVal: Double); safecall;
    function Get_AllowLinksInsideMaterial: WordBool; safecall;
    procedure Set_AllowLinksInsideMaterial(pVal: WordBool); safecall;
    function Get_FeedBetweenLinks: WordBool; safecall;
    procedure Set_FeedBetweenLinks(pVal: WordBool); safecall;
    function CutWithDisk2: IPaths; safecall;
    property SafeXYDistance: Double read Get_SafeXYDistance write Set_SafeXYDistance;
    property WidthOfFirstCut: Double read Get_WidthOfFirstCut write Set_WidthOfFirstCut;
    property DepthOfCut: Double read Get_DepthOfCut write Set_DepthOfCut;
    property LeadLength: Double read Get_LeadLength write Set_LeadLength;
    property MaxErrorOnGeometry: Double read Get_MaxErrorOnGeometry write Set_MaxErrorOnGeometry;
    property CleanerCutDepth: Double read Get_CleanerCutDepth write Set_CleanerCutDepth;
    property CleanerCutFeed: Double read Get_CleanerCutFeed write Set_CleanerCutFeed;
    property DistanceToStepAlongCurve: Double read Get_DistanceToStepAlongCurve write Set_DistanceToStepAlongCurve;
    property MaxErrorOnProfile: Double read Get_MaxErrorOnProfile write Set_MaxErrorOnProfile;
    property LeadInLength: Double read Get_LeadInLength write Set_LeadInLength;
    property LeadOutLength: Double read Get_LeadOutLength write Set_LeadOutLength;
    property CutOrder: AcamWheelCutOrder read Get_CutOrder write Set_CutOrder;
    property LeadInType: AcamWheelLeadType read Get_LeadInType write Set_LeadInType;
    property LeadOutType: AcamWheelLeadType read Get_LeadOutType write Set_LeadOutType;
    property CutWithDiskSide: WordBool read Get_CutWithDiskSide write Set_CutWithDiskSide;
    property Bidirectional: WordBool read Get_Bidirectional write Set_Bidirectional;
    property FinishPassOnly: WordBool read Get_FinishPassOnly write Set_FinishPassOnly;
    property DiskCanCutAboveMaterialTop: WordBool read Get_DiskCanCutAboveMaterialTop write Set_DiskCanCutAboveMaterialTop;
    property DiskCanCutBelowMaterialBottom: WordBool read Get_DiskCanCutBelowMaterialBottom write Set_DiskCanCutBelowMaterialBottom;
    property UseDirectRapid: WordBool read Get_UseDirectRapid write Set_UseDirectRapid;
    property InitialStock: Double read Get_InitialStock write Set_InitialStock;
    property MultiplePasses: WordBool read Get_MultiplePasses write Set_MultiplePasses;
    property Method: AcamWheelMethod read Get_Method write Set_Method;
    property ReverseGeometry: WordBool read Get_ReverseGeometry write Set_ReverseGeometry;
    property ReverseProfile: WordBool read Get_ReverseProfile write Set_ReverseProfile;
    property ChangeGeometryToolSide: WordBool read Get_ChangeGeometryToolSide write Set_ChangeGeometryToolSide;
    property AttachProfileAtStartPoint: WordBool read Get_AttachProfileAtStartPoint write Set_AttachProfileAtStartPoint;
    property FlipProfile: WordBool read Get_FlipProfile write Set_FlipProfile;
    property IncludeExtraPassesAtWalls: WordBool read Get_IncludeExtraPassesAtWalls write Set_IncludeExtraPassesAtWalls;
    property ManageGuardAngle: AcamWheelManageGuardAngle read Get_ManageGuardAngle write Set_ManageGuardAngle;
    property ManageGuardAngleAxisX: Double read Get_ManageGuardAngleAxisX write Set_ManageGuardAngleAxisX;
    property ManageGuardAngleAxisY: Double read Get_ManageGuardAngleAxisY write Set_ManageGuardAngleAxisY;
    property LeadInAngle: Double read Get_LeadInAngle write Set_LeadInAngle;
    property LeadOutAngle: Double read Get_LeadOutAngle write Set_LeadOutAngle;
    property AllowLinksInsideMaterial: WordBool read Get_AllowLinksInsideMaterial write Set_AllowLinksInsideMaterial;
    property FeedBetweenLinks: WordBool read Get_FeedBetweenLinks write Set_FeedBetweenLinks;
  end;

// *********************************************************************//
// DispIntf:  IWheelCutDataDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {15BB4321-E001-43DD-B90E-0EAD8496D824}
// *********************************************************************//
  IWheelCutDataDisp = dispinterface
    ['{15BB4321-E001-43DD-B90E-0EAD8496D824}']
    property SafeXYDistance: Double dispid 1;
    property WidthOfFirstCut: Double dispid 2;
    property DepthOfCut: Double dispid 3;
    property LeadLength: Double dispid 4;
    property MaxErrorOnGeometry: Double dispid 5;
    property CleanerCutDepth: Double dispid 6;
    property CleanerCutFeed: Double dispid 7;
    property DistanceToStepAlongCurve: Double dispid 8;
    property MaxErrorOnProfile: Double dispid 9;
    property LeadInLength: Double dispid 10;
    property LeadOutLength: Double dispid 11;
    property CutOrder: AcamWheelCutOrder dispid 12;
    property LeadInType: AcamWheelLeadType dispid 13;
    property LeadOutType: AcamWheelLeadType dispid 14;
    property CutWithDiskSide: WordBool dispid 15;
    property Bidirectional: WordBool dispid 16;
    property FinishPassOnly: WordBool dispid 17;
    property DiskCanCutAboveMaterialTop: WordBool dispid 18;
    property DiskCanCutBelowMaterialBottom: WordBool dispid 19;
    property UseDirectRapid: WordBool dispid 20;
    property InitialStock: Double dispid 21;
    property MultiplePasses: WordBool dispid 22;
    procedure SetSideProfile(const Path: IPath); dispid 23;
    procedure SetGeometry(const Path: IPath); dispid 24;
    function CutWithDisk: IPaths; dispid 25;
    property Method: AcamWheelMethod dispid 26;
    property ReverseGeometry: WordBool dispid 27;
    property ReverseProfile: WordBool dispid 28;
    property ChangeGeometryToolSide: WordBool dispid 29;
    property AttachProfileAtStartPoint: WordBool dispid 30;
    property FlipProfile: WordBool dispid 31;
    property IncludeExtraPassesAtWalls: WordBool dispid 32;
    property ManageGuardAngle: AcamWheelManageGuardAngle dispid 33;
    property ManageGuardAngleAxisX: Double dispid 34;
    property ManageGuardAngleAxisY: Double dispid 35;
    property LeadInAngle: Double dispid 36;
    property LeadOutAngle: Double dispid 37;
    property AllowLinksInsideMaterial: WordBool dispid 38;
    property FeedBetweenLinks: WordBool dispid 39;
    function CutWithDisk2: IPaths; dispid 40;
  end;

// *********************************************************************//
// Interface: ICut2GeosData
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {FDC0A3D7-3637-4C53-B086-6D5626EEF7F3}
// *********************************************************************//
  ICut2GeosData = interface(IDispatch)
    ['{FDC0A3D7-3637-4C53-B086-6D5626EEF7F3}']
    function Get_InitialXYStock: Single; safecall;
    procedure Set_InitialXYStock(pVal: Single); safecall;
    function Get_InitialZStock: Single; safecall;
    procedure Set_InitialZStock(pVal: Single); safecall;
    function Get_FinalXYStock: Single; safecall;
    procedure Set_FinalXYStock(pVal: Single); safecall;
    function Get_FinalZStock: Single; safecall;
    procedure Set_FinalZStock(pVal: Single); safecall;
    function Get_RapidDownDistance: Single; safecall;
    procedure Set_RapidDownDistance(pVal: Single); safecall;
    function CutBetween2Geometries(const Path1: IPath; const Path2: IPath): IPaths; safecall;
    property InitialXYStock: Single read Get_InitialXYStock write Set_InitialXYStock;
    property InitialZStock: Single read Get_InitialZStock write Set_InitialZStock;
    property FinalXYStock: Single read Get_FinalXYStock write Set_FinalXYStock;
    property FinalZStock: Single read Get_FinalZStock write Set_FinalZStock;
    property RapidDownDistance: Single read Get_RapidDownDistance write Set_RapidDownDistance;
  end;

// *********************************************************************//
// DispIntf:  ICut2GeosDataDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {FDC0A3D7-3637-4C53-B086-6D5626EEF7F3}
// *********************************************************************//
  ICut2GeosDataDisp = dispinterface
    ['{FDC0A3D7-3637-4C53-B086-6D5626EEF7F3}']
    property InitialXYStock: Single dispid 1;
    property InitialZStock: Single dispid 2;
    property FinalXYStock: Single dispid 3;
    property FinalZStock: Single dispid 4;
    property RapidDownDistance: Single dispid 5;
    function CutBetween2Geometries(const Path1: IPath; const Path2: IPath): IPaths; dispid 6;
  end;

// *********************************************************************//
// Interface: IWheelCutSurfaceData
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {D38EFD6D-F3CA-4AB7-AFC2-EBD515A57860}
// *********************************************************************//
  IWheelCutSurfaceData = interface(IDispatch)
    ['{D38EFD6D-F3CA-4AB7-AFC2-EBD515A57860}']
    function Get_RapidAtSafeLevel: WordBool; safecall;
    procedure Set_RapidAtSafeLevel(pVal: WordBool); safecall;
    function Get_Bidirectional: WordBool; safecall;
    procedure Set_Bidirectional(pVal: WordBool); safecall;
    function Get_BottomToTop: WordBool; safecall;
    procedure Set_BottomToTop(pVal: WordBool); safecall;
    function Get_CuttingOrder: AcamWheelCutSurfaceOrder; safecall;
    procedure Set_CuttingOrder(pVal: AcamWheelCutSurfaceOrder); safecall;
    function Get_UpperZ: Double; safecall;
    procedure Set_UpperZ(pVal: Double); safecall;
    function Get_LowerZ: Double; safecall;
    procedure Set_LowerZ(pVal: Double); safecall;
    function Get_Step: Double; safecall;
    procedure Set_Step(pVal: Double); safecall;
    function Get_ClearancePlane: Double; safecall;
    procedure Set_ClearancePlane(pVal: Double); safecall;
    function Get_MaximumDepth: Double; safecall;
    procedure Set_MaximumDepth(pVal: Double); safecall;
    function Get_MaterialTop: Double; safecall;
    procedure Set_MaterialTop(pVal: Double); safecall;
    function Get_MinDistForRapid: Double; safecall;
    procedure Set_MinDistForRapid(pVal: Double); safecall;
    function Get_DepthOfCut: Double; safecall;
    procedure Set_DepthOfCut(pVal: Double); safecall;
    function Get_CleanerCutDepth: Double; safecall;
    procedure Set_CleanerCutDepth(pVal: Double); safecall;
    function Get_OverlapDepth: Double; safecall;
    procedure Set_OverlapDepth(pVal: Double); safecall;
    function Get_ChordTolerance: Double; safecall;
    procedure Set_ChordTolerance(pVal: Double); safecall;
    function Get_LeadAndLinks: WordBool; safecall;
    procedure Set_LeadAndLinks(pVal: WordBool); safecall;
    function Get_LeadSmoothLinks: WordBool; safecall;
    procedure Set_LeadSmoothLinks(pVal: WordBool); safecall;
    function Get_LeadExtensionLength: Double; safecall;
    procedure Set_LeadExtensionLength(pVal: Double); safecall;
    function Get_LeadRampLength: Double; safecall;
    procedure Set_LeadRampLength(pVal: Double); safecall;
    function Get_LeadArcRadius: Double; safecall;
    procedure Set_LeadArcRadius(pVal: Double); safecall;
    function Get_LeadRampAngle: Double; safecall;
    procedure Set_LeadRampAngle(pVal: Double); safecall;
    function Get_CutDirection: AcamWheelCutDirection; safecall;
    procedure Set_CutDirection(pVal: AcamWheelCutDirection); safecall;
    function Get_FeedDownDistance: Double; safecall;
    procedure Set_FeedDownDistance(pVal: Double); safecall;
    function Get_CleanerCutFeed: Double; safecall;
    procedure Set_CleanerCutFeed(pVal: Double); safecall;
    function Get_Method: AcamWheelCutSurfaceMethod; safecall;
    procedure Set_Method(pVal: AcamWheelCutSurfaceMethod); safecall;
    procedure SetGuideCurve(const Path: IPath); safecall;
    function CutSurfacesWithDisk: IPaths; safecall;
    function CutSolidsWithDisk: IPaths; safecall;
    function Get_TrimToPlane: WordBool; safecall;
    procedure Set_TrimToPlane(pVal: WordBool); safecall;
    function Get_PlaneOffset: Double; safecall;
    procedure Set_PlaneOffset(pVal: Double); safecall;
    function Get_ReverseGuideCurve: WordBool; safecall;
    procedure Set_ReverseGuideCurve(pVal: WordBool); safecall;
    function Get_FlipHolder: WordBool; safecall;
    procedure Set_FlipHolder(pVal: WordBool); safecall;
    function Get_MaxLinkDistance: Double; safecall;
    procedure Set_MaxLinkDistance(pVal: Double); safecall;
    function Get_ManageGuardAngle: AcamWheelManageGuardAngle; safecall;
    procedure Set_ManageGuardAngle(pVal: AcamWheelManageGuardAngle); safecall;
    function Get_ManageGuardAngleAxisX: Double; safecall;
    procedure Set_ManageGuardAngleAxisX(pVal: Double); safecall;
    function Get_ManageGuardAngleAxisY: Double; safecall;
    procedure Set_ManageGuardAngleAxisY(pVal: Double); safecall;
    procedure SetBoundaries(const Paths: IPaths); safecall;
    property RapidAtSafeLevel: WordBool read Get_RapidAtSafeLevel write Set_RapidAtSafeLevel;
    property Bidirectional: WordBool read Get_Bidirectional write Set_Bidirectional;
    property BottomToTop: WordBool read Get_BottomToTop write Set_BottomToTop;
    property CuttingOrder: AcamWheelCutSurfaceOrder read Get_CuttingOrder write Set_CuttingOrder;
    property UpperZ: Double read Get_UpperZ write Set_UpperZ;
    property LowerZ: Double read Get_LowerZ write Set_LowerZ;
    property Step: Double read Get_Step write Set_Step;
    property ClearancePlane: Double read Get_ClearancePlane write Set_ClearancePlane;
    property MaximumDepth: Double read Get_MaximumDepth write Set_MaximumDepth;
    property MaterialTop: Double read Get_MaterialTop write Set_MaterialTop;
    property MinDistForRapid: Double read Get_MinDistForRapid write Set_MinDistForRapid;
    property DepthOfCut: Double read Get_DepthOfCut write Set_DepthOfCut;
    property CleanerCutDepth: Double read Get_CleanerCutDepth write Set_CleanerCutDepth;
    property OverlapDepth: Double read Get_OverlapDepth write Set_OverlapDepth;
    property ChordTolerance: Double read Get_ChordTolerance write Set_ChordTolerance;
    property LeadAndLinks: WordBool read Get_LeadAndLinks write Set_LeadAndLinks;
    property LeadSmoothLinks: WordBool read Get_LeadSmoothLinks write Set_LeadSmoothLinks;
    property LeadExtensionLength: Double read Get_LeadExtensionLength write Set_LeadExtensionLength;
    property LeadRampLength: Double read Get_LeadRampLength write Set_LeadRampLength;
    property LeadArcRadius: Double read Get_LeadArcRadius write Set_LeadArcRadius;
    property LeadRampAngle: Double read Get_LeadRampAngle write Set_LeadRampAngle;
    property CutDirection: AcamWheelCutDirection read Get_CutDirection write Set_CutDirection;
    property FeedDownDistance: Double read Get_FeedDownDistance write Set_FeedDownDistance;
    property CleanerCutFeed: Double read Get_CleanerCutFeed write Set_CleanerCutFeed;
    property Method: AcamWheelCutSurfaceMethod read Get_Method write Set_Method;
    property TrimToPlane: WordBool read Get_TrimToPlane write Set_TrimToPlane;
    property PlaneOffset: Double read Get_PlaneOffset write Set_PlaneOffset;
    property ReverseGuideCurve: WordBool read Get_ReverseGuideCurve write Set_ReverseGuideCurve;
    property FlipHolder: WordBool read Get_FlipHolder write Set_FlipHolder;
    property MaxLinkDistance: Double read Get_MaxLinkDistance write Set_MaxLinkDistance;
    property ManageGuardAngle: AcamWheelManageGuardAngle read Get_ManageGuardAngle write Set_ManageGuardAngle;
    property ManageGuardAngleAxisX: Double read Get_ManageGuardAngleAxisX write Set_ManageGuardAngleAxisX;
    property ManageGuardAngleAxisY: Double read Get_ManageGuardAngleAxisY write Set_ManageGuardAngleAxisY;
  end;

// *********************************************************************//
// DispIntf:  IWheelCutSurfaceDataDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {D38EFD6D-F3CA-4AB7-AFC2-EBD515A57860}
// *********************************************************************//
  IWheelCutSurfaceDataDisp = dispinterface
    ['{D38EFD6D-F3CA-4AB7-AFC2-EBD515A57860}']
    property RapidAtSafeLevel: WordBool dispid 1;
    property Bidirectional: WordBool dispid 2;
    property BottomToTop: WordBool dispid 3;
    property CuttingOrder: AcamWheelCutSurfaceOrder dispid 4;
    property UpperZ: Double dispid 5;
    property LowerZ: Double dispid 6;
    property Step: Double dispid 7;
    property ClearancePlane: Double dispid 8;
    property MaximumDepth: Double dispid 9;
    property MaterialTop: Double dispid 10;
    property MinDistForRapid: Double dispid 11;
    property DepthOfCut: Double dispid 12;
    property CleanerCutDepth: Double dispid 13;
    property OverlapDepth: Double dispid 14;
    property ChordTolerance: Double dispid 15;
    property LeadAndLinks: WordBool dispid 16;
    property LeadSmoothLinks: WordBool dispid 17;
    property LeadExtensionLength: Double dispid 18;
    property LeadRampLength: Double dispid 19;
    property LeadArcRadius: Double dispid 20;
    property LeadRampAngle: Double dispid 21;
    property CutDirection: AcamWheelCutDirection dispid 22;
    property FeedDownDistance: Double dispid 23;
    property CleanerCutFeed: Double dispid 24;
    property Method: AcamWheelCutSurfaceMethod dispid 25;
    procedure SetGuideCurve(const Path: IPath); dispid 26;
    function CutSurfacesWithDisk: IPaths; dispid 27;
    function CutSolidsWithDisk: IPaths; dispid 28;
    property TrimToPlane: WordBool dispid 29;
    property PlaneOffset: Double dispid 30;
    property ReverseGuideCurve: WordBool dispid 31;
    property FlipHolder: WordBool dispid 32;
    property MaxLinkDistance: Double dispid 33;
    property ManageGuardAngle: AcamWheelManageGuardAngle dispid 34;
    property ManageGuardAngleAxisX: Double dispid 35;
    property ManageGuardAngleAxisY: Double dispid 36;
    procedure SetBoundaries(const Paths: IPaths); dispid 37;
  end;

// *********************************************************************//
// Interface: ITagData
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {168BC969-8CFB-43FC-BA6D-AC4E3F02D1A5}
// *********************************************************************//
  ITagData = interface(IDispatch)
    ['{168BC969-8CFB-43FC-BA6D-AC4E3F02D1A5}']
    function Get_TagType: AcamTagType; safecall;
    procedure Set_TagType(pVal: AcamTagType); safecall;
    function Get_NumberOfTags: Integer; safecall;
    procedure Set_NumberOfTags(pVal: Integer); safecall;
    function Get_ApproximateInterval: Double; safecall;
    procedure Set_ApproximateInterval(pVal: Double); safecall;
    function Get_CornerAngle: Double; safecall;
    procedure Set_CornerAngle(pVal: Double); safecall;
    function Get_MinimumElementLength: Double; safecall;
    procedure Set_MinimumElementLength(pVal: Double); safecall;
    function Get_MaximumElementLength: Double; safecall;
    procedure Set_MaximumElementLength(pVal: Double); safecall;
    function Get_MinimumArcRadius: Double; safecall;
    procedure Set_MinimumArcRadius(pVal: Double); safecall;
    function Get_CentraliseToElements: WordBool; safecall;
    procedure Set_CentraliseToElements(pVal: WordBool); safecall;
    function Get_TagTopZ: Double; safecall;
    procedure Set_TagTopZ(pVal: Double); safecall;
    function Get_TagLength: Double; safecall;
    procedure Set_TagLength(pVal: Double); safecall;
    function Get_RampAngle: Double; safecall;
    procedure Set_RampAngle(pVal: Double); safecall;
    property TagType: AcamTagType read Get_TagType write Set_TagType;
    property NumberOfTags: Integer read Get_NumberOfTags write Set_NumberOfTags;
    property ApproximateInterval: Double read Get_ApproximateInterval write Set_ApproximateInterval;
    property CornerAngle: Double read Get_CornerAngle write Set_CornerAngle;
    property MinimumElementLength: Double read Get_MinimumElementLength write Set_MinimumElementLength;
    property MaximumElementLength: Double read Get_MaximumElementLength write Set_MaximumElementLength;
    property MinimumArcRadius: Double read Get_MinimumArcRadius write Set_MinimumArcRadius;
    property CentraliseToElements: WordBool read Get_CentraliseToElements write Set_CentraliseToElements;
    property TagTopZ: Double read Get_TagTopZ write Set_TagTopZ;
    property TagLength: Double read Get_TagLength write Set_TagLength;
    property RampAngle: Double read Get_RampAngle write Set_RampAngle;
  end;

// *********************************************************************//
// DispIntf:  ITagDataDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {168BC969-8CFB-43FC-BA6D-AC4E3F02D1A5}
// *********************************************************************//
  ITagDataDisp = dispinterface
    ['{168BC969-8CFB-43FC-BA6D-AC4E3F02D1A5}']
    property TagType: AcamTagType dispid 1;
    property NumberOfTags: Integer dispid 2;
    property ApproximateInterval: Double dispid 3;
    property CornerAngle: Double dispid 4;
    property MinimumElementLength: Double dispid 5;
    property MaximumElementLength: Double dispid 6;
    property MinimumArcRadius: Double dispid 7;
    property CentraliseToElements: WordBool dispid 8;
    property TagTopZ: Double dispid 9;
    property TagLength: Double dispid 10;
    property RampAngle: Double dispid 11;
  end;

// *********************************************************************//
// Interface: IRectangleProperties
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {D90170C0-89FC-11D2-98DF-00104B4AF281}
// *********************************************************************//
  IRectangleProperties = interface(IDispatch)
    ['{D90170C0-89FC-11D2-98DF-00104B4AF281}']
    function Get_Left: Double; safecall;
    function Get_Right: Double; safecall;
    function Get_Top: Double; safecall;
    function Get_Bottom: Double; safecall;
    function Get_Width: Double; safecall;
    function Get_Height: Double; safecall;
    property Left: Double read Get_Left;
    property Right: Double read Get_Right;
    property Top: Double read Get_Top;
    property Bottom: Double read Get_Bottom;
    property Width: Double read Get_Width;
    property Height: Double read Get_Height;
  end;

// *********************************************************************//
// DispIntf:  IRectanglePropertiesDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {D90170C0-89FC-11D2-98DF-00104B4AF281}
// *********************************************************************//
  IRectanglePropertiesDisp = dispinterface
    ['{D90170C0-89FC-11D2-98DF-00104B4AF281}']
    property Left: Double readonly dispid 1;
    property Right: Double readonly dispid 2;
    property Top: Double readonly dispid 3;
    property Bottom: Double readonly dispid 4;
    property Width: Double readonly dispid 5;
    property Height: Double readonly dispid 6;
  end;

// *********************************************************************//
// Interface: IElements
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {9F4323F0-A87B-11D2-9917-00104B4AF281}
// *********************************************************************//
  IElements = interface(IDispatch)
    ['{9F4323F0-A87B-11D2-9917-00104B4AF281}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: Integer): IElement; safecall;
    function Get_Count: Integer; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
  end;

// *********************************************************************//
// DispIntf:  IElementsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {9F4323F0-A87B-11D2-9917-00104B4AF281}
// *********************************************************************//
  IElementsDisp = dispinterface
    ['{9F4323F0-A87B-11D2-9917-00104B4AF281}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: Integer): IElement; dispid 0;
    property Count: Integer readonly dispid 1;
  end;

// *********************************************************************//
// Interface: ILaserData
// Flags:     (5056) Dual NonExtensible OleAutomation Restricted Dispatchable
// GUID:      {A04EAD00-CE41-11D2-B4B9-00C0DF227F4A}
// *********************************************************************//
  ILaserData = interface(IDispatch)
    ['{A04EAD00-CE41-11D2-B4B9-00C0DF227F4A}']
    function Get_McComp: AcamComp; safecall;
    procedure Set_McComp(pVal: AcamComp); safecall;
    function Get_XYCorners: AcamCorners; safecall;
    procedure Set_XYCorners(pVal: AcamCorners); safecall;
    function Get_LoopRadius: Single; safecall;
    procedure Set_LoopRadius(pVal: Single); safecall;
    function Get_OpNo: Smallint; safecall;
    procedure Set_OpNo(pVal: Smallint); safecall;
    function Get_OffsetNumber: Integer; safecall;
    procedure Set_OffsetNumber(pVal: Integer); safecall;
    function Get_BeamWidth: Single; safecall;
    procedure Set_BeamWidth(pVal: Single); safecall;
    function Get_CutFeed: Single; safecall;
    procedure Set_CutFeed(pVal: Single); safecall;
    function Get_Stock: Single; safecall;
    procedure Set_Stock(pVal: Single); safecall;
    function Get_WidthOfCut: Single; safecall;
    procedure Set_WidthOfCut(pVal: Single); safecall;
    function Get_CutDirection: Single; safecall;
    procedure Set_CutDirection(pVal: Single); safecall;
    function Get_ProcessType: Smallint; safecall;
    function Get_ClearAreaType: AcamPocketType; safecall;
    procedure Set_ClearAreaType(pVal: AcamPocketType); safecall;
    function Get_ChordError: Single; safecall;
    procedure Set_ChordError(pVal: Single); safecall;
    function Get_ToolAngleType: AcamToolAngleType; safecall;
    procedure Set_ToolAngleType(pVal: AcamToolAngleType); safecall;
    function Get_ToolAngle: Double; safecall;
    procedure Set_ToolAngle(pVal: Double); safecall;
    function Get_PolylineToolSide: AcamToolSide; safecall;
    procedure Set_PolylineToolSide(pVal: AcamToolSide); safecall;
    function CutPolylines: IPaths; safecall;
    procedure Set_MCAxisType(Param1: AcamAxis); safecall;
    procedure Set_ToolVectorX(Param1: Single); safecall;
    procedure Set_ToolVectorY(Param1: Single); safecall;
    procedure Set_ToolVectorZ(Param1: Single); safecall;
    procedure Set_RotationAngle(Param1: Double); safecall;
    procedure Set_TiltAngle(Param1: Double); safecall;
    function CutPath: IPaths; safecall;
    function ClearArea: IPaths; safecall;
    procedure Set_ClearanceDistance(Param1: Single); safecall;
    procedure Set_LeadInLength(Param1: Single); safecall;
    procedure Set_SafeRapidLevel(Param1: Single); safecall;
    procedure Set_CutHolesType(Param1: AcamCutHolesType); safecall;
    procedure Set_WhichHoles(Param1: AcamHoles); safecall;
    procedure Set_TraverseAtRPlane(Param1: WordBool); safecall;
    procedure Set_GivenHoleDiameter(Param1: Double); safecall;
    function CutHoles: IPaths; safecall;
    procedure Set_HolesLinear(Param1: WordBool); safecall;
    procedure Set_NumberOfCuts(Param1: Smallint); safecall;
    procedure Set_BeamLength(Param1: Single); safecall;
    procedure Set_RapidApproachDistance(Param1: Single); safecall;
    procedure Set_RapidToStart(Param1: WordBool); safecall;
    procedure Set_Use3DPolylines(Param1: WordBool); safecall;
    function CutBetweenContours(const ProgrammingGeometry: IPath; const AuxiliaryGeometry: IPath): IPath; safecall;
    function Get_Attribute(const Index: WideString): OleVariant; safecall;
    procedure Set_Attribute(const Index: WideString; pVal: OleVariant); safecall;
    function GetAttributeCount: Integer; safecall;
    function GetAttributeName(Index: Integer): WideString; safecall;
    procedure DeleteAttribute(const Index: WideString); safecall;
    function ManualToolPath(StartX: Double; StartY: Double; StartZ: Double): ILaserManualToolPath; safecall;
    function Get_PolylineTangencyTolerance: Double; safecall;
    procedure Set_PolylineTangencyTolerance(pVal: Double); safecall;
    function Get_StepLength: Single; safecall;
    procedure Set_StepLength(pVal: Single); safecall;
    property McComp: AcamComp read Get_McComp write Set_McComp;
    property XYCorners: AcamCorners read Get_XYCorners write Set_XYCorners;
    property LoopRadius: Single read Get_LoopRadius write Set_LoopRadius;
    property OpNo: Smallint read Get_OpNo write Set_OpNo;
    property OffsetNumber: Integer read Get_OffsetNumber write Set_OffsetNumber;
    property BeamWidth: Single read Get_BeamWidth write Set_BeamWidth;
    property CutFeed: Single read Get_CutFeed write Set_CutFeed;
    property Stock: Single read Get_Stock write Set_Stock;
    property WidthOfCut: Single read Get_WidthOfCut write Set_WidthOfCut;
    property CutDirection: Single read Get_CutDirection write Set_CutDirection;
    property ProcessType: Smallint read Get_ProcessType;
    property ClearAreaType: AcamPocketType read Get_ClearAreaType write Set_ClearAreaType;
    property ChordError: Single read Get_ChordError write Set_ChordError;
    property ToolAngleType: AcamToolAngleType read Get_ToolAngleType write Set_ToolAngleType;
    property ToolAngle: Double read Get_ToolAngle write Set_ToolAngle;
    property PolylineToolSide: AcamToolSide read Get_PolylineToolSide write Set_PolylineToolSide;
    property MCAxisType: AcamAxis write Set_MCAxisType;
    property ToolVectorX: Single write Set_ToolVectorX;
    property ToolVectorY: Single write Set_ToolVectorY;
    property ToolVectorZ: Single write Set_ToolVectorZ;
    property RotationAngle: Double write Set_RotationAngle;
    property TiltAngle: Double write Set_TiltAngle;
    property ClearanceDistance: Single write Set_ClearanceDistance;
    property LeadInLength: Single write Set_LeadInLength;
    property SafeRapidLevel: Single write Set_SafeRapidLevel;
    property CutHolesType: AcamCutHolesType write Set_CutHolesType;
    property WhichHoles: AcamHoles write Set_WhichHoles;
    property TraverseAtRPlane: WordBool write Set_TraverseAtRPlane;
    property GivenHoleDiameter: Double write Set_GivenHoleDiameter;
    property HolesLinear: WordBool write Set_HolesLinear;
    property NumberOfCuts: Smallint write Set_NumberOfCuts;
    property BeamLength: Single write Set_BeamLength;
    property RapidApproachDistance: Single write Set_RapidApproachDistance;
    property RapidToStart: WordBool write Set_RapidToStart;
    property Use3DPolylines: WordBool write Set_Use3DPolylines;
    property Attribute[const Index: WideString]: OleVariant read Get_Attribute write Set_Attribute;
    property PolylineTangencyTolerance: Double read Get_PolylineTangencyTolerance write Set_PolylineTangencyTolerance;
    property StepLength: Single read Get_StepLength write Set_StepLength;
  end;

// *********************************************************************//
// DispIntf:  ILaserDataDisp
// Flags:     (5056) Dual NonExtensible OleAutomation Restricted Dispatchable
// GUID:      {A04EAD00-CE41-11D2-B4B9-00C0DF227F4A}
// *********************************************************************//
  ILaserDataDisp = dispinterface
    ['{A04EAD00-CE41-11D2-B4B9-00C0DF227F4A}']
    property McComp: AcamComp dispid 1;
    property XYCorners: AcamCorners dispid 2;
    property LoopRadius: Single dispid 3;
    property OpNo: Smallint dispid 4;
    property OffsetNumber: Integer dispid 7;
    property BeamWidth: Single dispid 8;
    property CutFeed: Single dispid 10;
    property Stock: Single dispid 12;
    property WidthOfCut: Single dispid 13;
    property CutDirection: Single dispid 14;
    property ProcessType: Smallint readonly dispid 15;
    property ClearAreaType: AcamPocketType dispid 45;
    property ChordError: Single dispid 55;
    property ToolAngleType: AcamToolAngleType dispid 60;
    property ToolAngle: Double dispid 61;
    property PolylineToolSide: AcamToolSide dispid 62;
    function CutPolylines: IPaths; dispid 63;
    property MCAxisType: AcamAxis writeonly dispid 69;
    property ToolVectorX: Single writeonly dispid 91;
    property ToolVectorY: Single writeonly dispid 92;
    property ToolVectorZ: Single writeonly dispid 93;
    property RotationAngle: Double writeonly dispid 94;
    property TiltAngle: Double writeonly dispid 95;
    function CutPath: IPaths; dispid 100;
    function ClearArea: IPaths; dispid 101;
    property ClearanceDistance: Single writeonly dispid 102;
    property LeadInLength: Single writeonly dispid 103;
    property SafeRapidLevel: Single writeonly dispid 104;
    property CutHolesType: AcamCutHolesType writeonly dispid 105;
    property WhichHoles: AcamHoles writeonly dispid 106;
    property TraverseAtRPlane: WordBool writeonly dispid 107;
    property GivenHoleDiameter: Double writeonly dispid 108;
    function CutHoles: IPaths; dispid 109;
    property HolesLinear: WordBool writeonly dispid 110;
    property NumberOfCuts: Smallint writeonly dispid 111;
    property BeamLength: Single writeonly dispid 112;
    property RapidApproachDistance: Single writeonly dispid 113;
    property RapidToStart: WordBool writeonly dispid 114;
    property Use3DPolylines: WordBool writeonly dispid 115;
    function CutBetweenContours(const ProgrammingGeometry: IPath; const AuxiliaryGeometry: IPath): IPath; dispid 116;
    property Attribute[const Index: WideString]: OleVariant dispid 1003;
    function GetAttributeCount: Integer; dispid 1004;
    function GetAttributeName(Index: Integer): WideString; dispid 1005;
    procedure DeleteAttribute(const Index: WideString); dispid 1006;
    function ManualToolPath(StartX: Double; StartY: Double; StartZ: Double): ILaserManualToolPath; dispid 1007;
    property PolylineTangencyTolerance: Double dispid 1008;
    property StepLength: Single dispid 1009;
  end;

// *********************************************************************//
// Interface: ILaserManualToolPath
// Flags:     (5056) Dual NonExtensible OleAutomation Restricted Dispatchable
// GUID:      {B83AD176-740A-46CF-BC50-926903796D07}
// *********************************************************************//
  ILaserManualToolPath = interface(IDispatch)
    ['{B83AD176-740A-46CF-BC50-926903796D07}']
    procedure Add2DLine(X: Double; Y: Double); safecall;
    procedure Add3DLine(X: Double; Y: Double; Z: Double); safecall;
    procedure Add2DRapid(X: Double; Y: Double); safecall;
    procedure Add3DRapid(X: Double; Y: Double; Z: Double); safecall;
    procedure Add2DArcPointRadius(X: Double; Y: Double; Radius: Double; CW: WordBool; 
                                  Over180: WordBool); safecall;
    procedure Add3DArcPointRadius(X: Double; Y: Double; Z: Double; Radius: Double; CW: WordBool; 
                                  Over180: WordBool); safecall;
    procedure Add2DArc2Point(X2: Double; Y2: Double; X3: Double; Y3: Double); safecall;
    procedure Add3DArc2Point(X2: Double; Y2: Double; X3: Double; Y3: Double; Z3: Double); safecall;
    procedure Add2DTanArcPoint(X: Double; Y: Double); safecall;
    procedure Add3DTanArcPoint(X: Double; Y: Double; Z: Double); safecall;
    procedure Add2DArcPointCenter(X: Double; Y: Double; XCen: Double; YCen: Double; CW: WordBool); safecall;
    procedure Add3DArcPointCenter(X: Double; Y: Double; Z: Double; XCen: Double; YCen: Double; 
                                  CW: WordBool); safecall;
    procedure Add2DArcCenterIncludedAngle(XCen: Double; YCen: Double; Angle: Double); safecall;
    procedure Add3DArcCenterIncludedAngle(XCen: Double; YCen: Double; Angle: Double; EndZ: Double); safecall;
    function Finish: IPaths; safecall;
    procedure Add3DLineAndToolVector(X: Double; Y: Double; Z: Double; XVector: Double; 
                                     YVector: Double; ZVector: Double); safecall;
    procedure SetStartToolVector(XVector: Double; YVector: Double; ZVector: Double); safecall;
    procedure Add3DRapidAndToolVector(X: Double; Y: Double; Z: Double; XVector: Double; 
                                      YVector: Double; ZVector: Double); safecall;
  end;

// *********************************************************************//
// DispIntf:  ILaserManualToolPathDisp
// Flags:     (5056) Dual NonExtensible OleAutomation Restricted Dispatchable
// GUID:      {B83AD176-740A-46CF-BC50-926903796D07}
// *********************************************************************//
  ILaserManualToolPathDisp = dispinterface
    ['{B83AD176-740A-46CF-BC50-926903796D07}']
    procedure Add2DLine(X: Double; Y: Double); dispid 1;
    procedure Add3DLine(X: Double; Y: Double; Z: Double); dispid 2;
    procedure Add2DRapid(X: Double; Y: Double); dispid 3;
    procedure Add3DRapid(X: Double; Y: Double; Z: Double); dispid 4;
    procedure Add2DArcPointRadius(X: Double; Y: Double; Radius: Double; CW: WordBool; 
                                  Over180: WordBool); dispid 5;
    procedure Add3DArcPointRadius(X: Double; Y: Double; Z: Double; Radius: Double; CW: WordBool; 
                                  Over180: WordBool); dispid 6;
    procedure Add2DArc2Point(X2: Double; Y2: Double; X3: Double; Y3: Double); dispid 7;
    procedure Add3DArc2Point(X2: Double; Y2: Double; X3: Double; Y3: Double; Z3: Double); dispid 8;
    procedure Add2DTanArcPoint(X: Double; Y: Double); dispid 9;
    procedure Add3DTanArcPoint(X: Double; Y: Double; Z: Double); dispid 10;
    procedure Add2DArcPointCenter(X: Double; Y: Double; XCen: Double; YCen: Double; CW: WordBool); dispid 11;
    procedure Add3DArcPointCenter(X: Double; Y: Double; Z: Double; XCen: Double; YCen: Double; 
                                  CW: WordBool); dispid 12;
    procedure Add2DArcCenterIncludedAngle(XCen: Double; YCen: Double; Angle: Double); dispid 13;
    procedure Add3DArcCenterIncludedAngle(XCen: Double; YCen: Double; Angle: Double; EndZ: Double); dispid 14;
    function Finish: IPaths; dispid 15;
    procedure Add3DLineAndToolVector(X: Double; Y: Double; Z: Double; XVector: Double; 
                                     YVector: Double; ZVector: Double); dispid 16;
    procedure SetStartToolVector(XVector: Double; YVector: Double; ZVector: Double); dispid 17;
    procedure Add3DRapidAndToolVector(X: Double; Y: Double; Z: Double; XVector: Double; 
                                      YVector: Double; ZVector: Double); dispid 18;
  end;

// *********************************************************************//
// Interface: IWireData
// Flags:     (5056) Dual NonExtensible OleAutomation Restricted Dispatchable
// GUID:      {5D5DF2A0-5937-11D2-9890-00104B4AF281}
// *********************************************************************//
  IWireData = interface(IDispatch)
    ['{5D5DF2A0-5937-11D2-9890-00104B4AF281}']
    function Get_McComp: AcamComp; safecall;
    procedure Set_McComp(pVal: AcamComp); safecall;
    function Get_XYCorners: AcamCorners; safecall;
    procedure Set_XYCorners(pVal: AcamCorners); safecall;
    function Get_LoopRadius: Single; safecall;
    procedure Set_LoopRadius(pVal: Single); safecall;
    function Get_OpNo: Smallint; safecall;
    procedure Set_OpNo(pVal: Smallint); safecall;
    function Get_ProgramingZ: Double; safecall;
    procedure Set_ProgramingZ(pVal: Double); safecall;
    function Get_AuxiliaryZ: Double; safecall;
    procedure Set_AuxiliaryZ(pVal: Double); safecall;
    function Get_WireAngle: Double; safecall;
    procedure Set_WireAngle(pVal: Double); safecall;
    function Get_WireDiameter: Double; safecall;
    procedure Set_WireDiameter(pVal: Double); safecall;
    function Get_NumberOfCuts: Smallint; safecall;
    procedure Set_NumberOfCuts(pVal: Smallint); safecall;
    function Get_CutFeed: Single; safecall;
    procedure Set_CutFeed(pVal: Single); safecall;
    function Get_SupportTags: AcamTagAction; safecall;
    procedure Set_SupportTags(pVal: AcamTagAction); safecall;
    function Get_TagLength: Double; safecall;
    procedure Set_TagLength(pVal: Double); safecall;
    function Get_LeadInLength: Single; safecall;
    procedure Set_LeadInLength(pVal: Single); safecall;
    function Get_LeadOutLength: Single; safecall;
    procedure Set_LeadOutLength(pVal: Single); safecall;
    function Get_StartInMaterial: WordBool; safecall;
    procedure Set_StartInMaterial(pVal: WordBool); safecall;
    function Get_MakeLeadInPerp: WordBool; safecall;
    procedure Set_MakeLeadInPerp(pVal: WordBool); safecall;
    function Get_Bidirectional: WordBool; safecall;
    procedure Set_Bidirectional(pVal: WordBool); safecall;
    function Get_CutNumberToCutTag: Smallint; safecall;
    procedure Set_CutNumberToCutTag(pVal: Smallint); safecall;
    procedure Cut2AxisShape; safecall;
    procedure SetStartCircle(const Path: IPath); safecall;
    procedure SetStartElement(const Elem: IElement); safecall;
    function Get_OffsetNumber(i: Smallint): Integer; safecall;
    procedure Set_OffsetNumber(i: Smallint; pVal: Integer); safecall;
    function Get_Stock(i: Smallint): Single; safecall;
    procedure Set_Stock(i: Smallint; pVal: Single); safecall;
    function Get_Generator(i: Smallint): Integer; safecall;
    procedure Set_Generator(i: Smallint; pVal: Integer); safecall;
    function Get_Attribute(const Index: WideString): OleVariant; safecall;
    procedure Set_Attribute(const Index: WideString; pVal: OleVariant); safecall;
    function GetAttributeCount: Integer; safecall;
    function GetAttributeName(Index: Integer): WideString; safecall;
    procedure DeleteAttribute(const Index: WideString); safecall;
    procedure Cut4AxisShape; safecall;
    procedure SetProgrammingGeometry(const Path: IPath); safecall;
    procedure SetAuxiliaryGeometry(const Path: IPath); safecall;
    function Get_ChordTolerance: Single; safecall;
    procedure Set_ChordTolerance(pVal: Single); safecall;
    procedure Set_ControlPoints(Param1: AcamWireControlPoints); safecall;
    function Get_ClearWidthOfCut: Single; safecall;
    procedure Set_ClearWidthOfCut(pVal: Single); safecall;
    function Get_ClearLeadInLength: Single; safecall;
    procedure Set_ClearLeadInLength(pVal: Single); safecall;
    function Get_ClearTwoMoveLeadIn: WordBool; safecall;
    procedure Set_ClearTwoMoveLeadIn(pVal: WordBool); safecall;
    function ClearArea(const Path: IPath): IPaths; safecall;
    function Get_ClearStartPointX: Double; safecall;
    procedure Set_ClearStartPointX(pVal: Double); safecall;
    function Get_ClearStartPointY: Double; safecall;
    procedure Set_ClearStartPointY(pVal: Double); safecall;
    procedure AssociateGeometry(const Geo: IDispatch; Flag: Integer); safecall;
    procedure AssociateToolPaths(const Path: IPaths); safecall;
    procedure SetUpdateFunction(const FunctionName: WideString); safecall;
    procedure SetEditFunction(const FunctionName: WideString); safecall;
    function Get_AttributeOp(const Index: WideString): OleVariant; safecall;
    procedure Set_AttributeOp(const Index: WideString; pVal: OleVariant); safecall;
    procedure SetSelectForStyleFunction(const FunctionName: WideString); safecall;
    function GetGeometries: IAlphacamObjects; safecall;
    procedure SetBeforeAddGeometriesFunction(const FunctionName: WideString); safecall;
    procedure SetBeforeRemoveGeometryFunction(const FunctionName: WideString); safecall;
    procedure SetBitmap(const BmpFileName: WideString); safecall;
    property McComp: AcamComp read Get_McComp write Set_McComp;
    property XYCorners: AcamCorners read Get_XYCorners write Set_XYCorners;
    property LoopRadius: Single read Get_LoopRadius write Set_LoopRadius;
    property OpNo: Smallint read Get_OpNo write Set_OpNo;
    property ProgramingZ: Double read Get_ProgramingZ write Set_ProgramingZ;
    property AuxiliaryZ: Double read Get_AuxiliaryZ write Set_AuxiliaryZ;
    property WireAngle: Double read Get_WireAngle write Set_WireAngle;
    property WireDiameter: Double read Get_WireDiameter write Set_WireDiameter;
    property NumberOfCuts: Smallint read Get_NumberOfCuts write Set_NumberOfCuts;
    property CutFeed: Single read Get_CutFeed write Set_CutFeed;
    property SupportTags: AcamTagAction read Get_SupportTags write Set_SupportTags;
    property TagLength: Double read Get_TagLength write Set_TagLength;
    property LeadInLength: Single read Get_LeadInLength write Set_LeadInLength;
    property LeadOutLength: Single read Get_LeadOutLength write Set_LeadOutLength;
    property StartInMaterial: WordBool read Get_StartInMaterial write Set_StartInMaterial;
    property MakeLeadInPerp: WordBool read Get_MakeLeadInPerp write Set_MakeLeadInPerp;
    property Bidirectional: WordBool read Get_Bidirectional write Set_Bidirectional;
    property CutNumberToCutTag: Smallint read Get_CutNumberToCutTag write Set_CutNumberToCutTag;
    property OffsetNumber[i: Smallint]: Integer read Get_OffsetNumber write Set_OffsetNumber;
    property Stock[i: Smallint]: Single read Get_Stock write Set_Stock;
    property Generator[i: Smallint]: Integer read Get_Generator write Set_Generator;
    property Attribute[const Index: WideString]: OleVariant read Get_Attribute write Set_Attribute;
    property ChordTolerance: Single read Get_ChordTolerance write Set_ChordTolerance;
    property ControlPoints: AcamWireControlPoints write Set_ControlPoints;
    property ClearWidthOfCut: Single read Get_ClearWidthOfCut write Set_ClearWidthOfCut;
    property ClearLeadInLength: Single read Get_ClearLeadInLength write Set_ClearLeadInLength;
    property ClearTwoMoveLeadIn: WordBool read Get_ClearTwoMoveLeadIn write Set_ClearTwoMoveLeadIn;
    property ClearStartPointX: Double read Get_ClearStartPointX write Set_ClearStartPointX;
    property ClearStartPointY: Double read Get_ClearStartPointY write Set_ClearStartPointY;
    property AttributeOp[const Index: WideString]: OleVariant read Get_AttributeOp write Set_AttributeOp;
  end;

// *********************************************************************//
// DispIntf:  IWireDataDisp
// Flags:     (5056) Dual NonExtensible OleAutomation Restricted Dispatchable
// GUID:      {5D5DF2A0-5937-11D2-9890-00104B4AF281}
// *********************************************************************//
  IWireDataDisp = dispinterface
    ['{5D5DF2A0-5937-11D2-9890-00104B4AF281}']
    property McComp: AcamComp dispid 1;
    property XYCorners: AcamCorners dispid 2;
    property LoopRadius: Single dispid 3;
    property OpNo: Smallint dispid 4;
    property ProgramingZ: Double dispid 5;
    property AuxiliaryZ: Double dispid 6;
    property WireAngle: Double dispid 7;
    property WireDiameter: Double dispid 8;
    property NumberOfCuts: Smallint dispid 9;
    property CutFeed: Single dispid 10;
    property SupportTags: AcamTagAction dispid 11;
    property TagLength: Double dispid 12;
    property LeadInLength: Single dispid 13;
    property LeadOutLength: Single dispid 14;
    property StartInMaterial: WordBool dispid 15;
    property MakeLeadInPerp: WordBool dispid 16;
    property Bidirectional: WordBool dispid 17;
    property CutNumberToCutTag: Smallint dispid 18;
    procedure Cut2AxisShape; dispid 19;
    procedure SetStartCircle(const Path: IPath); dispid 20;
    procedure SetStartElement(const Elem: IElement); dispid 21;
    property OffsetNumber[i: Smallint]: Integer dispid 22;
    property Stock[i: Smallint]: Single dispid 23;
    property Generator[i: Smallint]: Integer dispid 24;
    property Attribute[const Index: WideString]: OleVariant dispid 1003;
    function GetAttributeCount: Integer; dispid 1004;
    function GetAttributeName(Index: Integer): WideString; dispid 1005;
    procedure DeleteAttribute(const Index: WideString); dispid 1006;
    procedure Cut4AxisShape; dispid 2000;
    procedure SetProgrammingGeometry(const Path: IPath); dispid 2001;
    procedure SetAuxiliaryGeometry(const Path: IPath); dispid 2002;
    property ChordTolerance: Single dispid 2003;
    property ControlPoints: AcamWireControlPoints writeonly dispid 2004;
    property ClearWidthOfCut: Single dispid 2005;
    property ClearLeadInLength: Single dispid 2006;
    property ClearTwoMoveLeadIn: WordBool dispid 2007;
    function ClearArea(const Path: IPath): IPaths; dispid 2008;
    property ClearStartPointX: Double dispid 2009;
    property ClearStartPointY: Double dispid 2010;
    procedure AssociateGeometry(const Geo: IDispatch; Flag: Integer); dispid 2162;
    procedure AssociateToolPaths(const Path: IPaths); dispid 2163;
    procedure SetUpdateFunction(const FunctionName: WideString); dispid 2164;
    procedure SetEditFunction(const FunctionName: WideString); dispid 2165;
    property AttributeOp[const Index: WideString]: OleVariant dispid 2166;
    procedure SetSelectForStyleFunction(const FunctionName: WideString); dispid 2167;
    function GetGeometries: IAlphacamObjects; dispid 2168;
    procedure SetBeforeAddGeometriesFunction(const FunctionName: WideString); dispid 2169;
    procedure SetBeforeRemoveGeometryFunction(const FunctionName: WideString); dispid 2170;
    procedure SetBitmap(const BmpFileName: WideString); dispid 2171;
  end;

// *********************************************************************//
// Interface: ITurnData
// Flags:     (5056) Dual NonExtensible OleAutomation Restricted Dispatchable
// GUID:      {DB20F6E0-A006-11D2-9909-00104B4AF281}
// *********************************************************************//
  ITurnData = interface(IDispatch)
    ['{DB20F6E0-A006-11D2-9909-00104B4AF281}']
    function Get_ToolNumber: Integer; safecall;
    procedure Set_ToolNumber(pVal: Integer); safecall;
    function Get_OffsetNumber: Integer; safecall;
    procedure Set_OffsetNumber(pVal: Integer); safecall;
    function Get_Speed: Single; safecall;
    procedure Set_Speed(pVal: Single); safecall;
    function Get_Stock: Single; safecall;
    procedure Set_Stock(pVal: Single); safecall;
    function Get_Coolant: AcamCoolant; safecall;
    procedure Set_Coolant(pVal: AcamCoolant); safecall;
    function Get_OpNo: Smallint; safecall;
    procedure Set_OpNo(pVal: Smallint); safecall;
    function Get_McComp: AcamComp; safecall;
    procedure Set_McComp(pVal: AcamComp); safecall;
    function Get_ProcessType: Smallint; safecall;
    function Get_Bidirectional: WordBool; safecall;
    procedure Set_Bidirectional(pVal: WordBool); safecall;
    function Get_DwellTime: Single; safecall;
    procedure Set_DwellTime(pVal: Single); safecall;
    function Get_PeckDistance: Single; safecall;
    procedure Set_PeckDistance(pVal: Single); safecall;
    function Get_ThreadPitch: Single; safecall;
    procedure Set_ThreadPitch(pVal: Single); safecall;
    function Get_Attribute(const Index: WideString): OleVariant; safecall;
    procedure Set_Attribute(const Index: WideString; pVal: OleVariant); safecall;
    function Get_FaceStock: Single; safecall;
    procedure Set_FaceStock(pVal: Single); safecall;
    function Get_DiameterStock: Single; safecall;
    procedure Set_DiameterStock(pVal: Single); safecall;
    function Get_DepthOfCut: Single; safecall;
    procedure Set_DepthOfCut(pVal: Single); safecall;
    function Get_FeedInDistance: Single; safecall;
    procedure Set_FeedInDistance(pVal: Single); safecall;
    function Get_BackOffDistancePerCut: Single; safecall;
    procedure Set_BackOffDistancePerCut(pVal: Single); safecall;
    function Get_CleanProfileWithEachCut: WordBool; safecall;
    procedure Set_CleanProfileWithEachCut(pVal: WordBool); safecall;
    function Get_FeedX: Single; safecall;
    procedure Set_FeedX(pVal: Single); safecall;
    function Get_FeedXZ: Single; safecall;
    procedure Set_FeedXZ(pVal: Single); safecall;
    function Get_FeedZ: Single; safecall;
    procedure Set_FeedZ(pVal: Single); safecall;
    procedure Set_Billet(const Param1: IPath); safecall;
    procedure Set_Part(const Param1: IPath); safecall;
    procedure Set_RoughType(Param1: AcamRoughType); safecall;
    procedure SetToolSafePoint(Z: Double; Rad: Double); safecall;
    function Get_CannedCycle: WordBool; safecall;
    procedure Set_CannedCycle(pVal: WordBool); safecall;
    procedure SetRapidControlPoint(Z: Double; Rad: Double); safecall;
    procedure SetToolChangePoint(Z: Double; Rad: Double); safecall;
    function Get_FaceDownToRad: Single; safecall;
    procedure Set_FaceDownToRad(pVal: Single); safecall;
    function Get_OffsetForFirstCut: Single; safecall;
    procedure Set_OffsetForFirstCut(pVal: Single); safecall;
    function Get_CheckClearanceAngle: WordBool; safecall;
    procedure Set_CheckClearanceAngle(pVal: WordBool); safecall;
    procedure Set_PocketType(Param1: AcamTurnPocketType); safecall;
    procedure Rough; safecall;
    procedure GotoToolChangePoint; safecall;
    procedure Face; safecall;
    procedure Drill; safecall;
    procedure Pocket; safecall;
    procedure AddPartSection(const Path: IPath; StartZ: Double; StartRad: Double; EndZ: Double; 
                             EndRad: Double); safecall;
    procedure Finish; safecall;
    procedure Set_MoveBetweenSections(Param1: AcamMoveType); safecall;
    procedure Set_AutoLeadIn(Param1: AcamAutoLeadType); safecall;
    procedure Set_AutoLeadOut(Param1: AcamAutoLeadType); safecall;
    procedure Set_AutoLeadLength(Param1: Single); safecall;
    procedure Set_FoulAction(Param1: AcamFoulAction); safecall;
    procedure Set_GrooveType(Param1: AcamGrooveType); safecall;
    procedure Set_GrooveProcess(Param1: AcamGrooveProcess); safecall;
    procedure Groove; safecall;
    procedure Set_GrooveHolderClearance(Param1: Single); safecall;
    procedure Set_StartOfHole(Param1: Single); safecall;
    procedure Set_EndOfHole(Param1: Single); safecall;
    procedure Set_RetractPartial(Param1: WordBool); safecall;
    procedure Set_HoleDepthIsShoulder(Param1: WordBool); safecall;
    procedure Set_StartOfTapFeed(Param1: Single); safecall;
    procedure Set_EndOfTapThread(Param1: Single); safecall;
    procedure Set_TapHolderIsFloating(Param1: WordBool); safecall;
    procedure Tap; safecall;
    procedure SetGrooveFlatBottom(Z: Double; Rad: Double); safecall;
    procedure Set_PartOffZ(Param1: Single); safecall;
    procedure Set_PartOffFinishDiameter(Param1: Single); safecall;
    procedure Set_PartOffFirstDiameter(Param1: Single); safecall;
    procedure Set_PartOffFeedPerCent(Param1: Single); safecall;
    procedure Set_PartOffChamferWidth(Param1: Single); safecall;
    procedure Set_PartOffChamferDiameter(Param1: Single); safecall;
    procedure Set_PartOffSideClearance(Param1: Single); safecall;
    procedure Set_PartOffMethod(Param1: AcamPartOffMethod); safecall;
    procedure PartOff; safecall;
    function GetAttributeCount: Integer; safecall;
    function GetAttributeName(Index: Integer): WideString; safecall;
    procedure Set_RapidOrtho(Param1: WordBool); safecall;
    procedure SetToolChangePointForTurret(Z: Double; Rad: Double; Turret: AcamLatheTurret; 
                                          Station: AcamLatheStation); safecall;
    procedure SetSyncPoints(const Path1: IPath; Z1: Double; Rad1: Double; const Path2: IPath; 
                            Z2: Double; Rad2: Double); safecall;
    procedure Set_LagDistanceForSecondTool(Param1: Single); safecall;
    procedure BalancedRough; safecall;
    procedure BalancedFinish; safecall;
    procedure Set_StockForSecondTool(Param1: Single); safecall;
    procedure DeleteAttribute(const Index: WideString); safecall;
    function Get_ThreadData: ITurnThreadData; safecall;
    procedure Set_ThreadFileName(const Param1: WideString); safecall;
    procedure Thread; safecall;
    function ManualToolPath(StartZ: Double; StartRad: Double): ITurnManualToolPath; safecall;
    function GetToolChangePointForTurret(Turret: AcamLatheTurret; Station: AcamLatheStation; 
                                         out Z: Double; out Rad: Double): WordBool; safecall;
    function Get_LiftOff: AcamMoveType; safecall;
    procedure Set_LiftOff(pVal: AcamMoveType); safecall;
    function Get_RetractAmount: Single; safecall;
    procedure Set_RetractAmount(pVal: Single); safecall;
    function Get_RoughMethod: AcamRoughMethod; safecall;
    procedure Set_RoughMethod(pVal: AcamRoughMethod); safecall;
    function Get_ToolCanReEnterProfile: WordBool; safecall;
    procedure Set_ToolCanReEnterProfile(pVal: WordBool); safecall;
    procedure Set_PartOffSpeedPerCent(Param1: Single); safecall;
    procedure Set_PartOffUsePartCatcher(Param1: WordBool); safecall;
    procedure Set_AutoLeadLengthIn(Param1: Single); safecall;
    procedure Set_AutoLeadLengthOut(Param1: Single); safecall;
    procedure Set_RapidApproach(Param1: AcamPostRapidApproach); safecall;
    procedure Set_RapidApproachSecurityZ(Param1: Single); safecall;
    procedure Set_RapidApproachSecurityX(Param1: Single); safecall;
    procedure Set_RapidRetract(Param1: AcamPostRapidRetract); safecall;
    procedure Set_RapidRetractSecurityZ(Param1: Single); safecall;
    procedure Set_RapidRetractSecurityX(Param1: Single); safecall;
    procedure Set_OpGroup(Param1: Integer); safecall;
    function Get_GrooveData: ITurnGrooveData; safecall;
    procedure Set_AutoLeadAngleIn(Param1: Single); safecall;
    procedure Set_AutoLeadAngleOut(Param1: Single); safecall;
    procedure Set_UseEnhancedRoughDirectionMethod(Param1: WordBool); safecall;
    function Get_DrillRapidApproachDistance: Single; safecall;
    procedure Set_DrillRapidApproachDistance(pVal: Single); safecall;
    function Get_DrillPeckRetractDistance: Single; safecall;
    procedure Set_DrillPeckRetractDistance(pVal: Single); safecall;
    function Get_FeedOutDistance: Single; safecall;
    procedure Set_FeedOutDistance(pVal: Single); safecall;
    function Get_SpeedType: AcamLatheSpeed; safecall;
    procedure Set_SpeedType(pVal: AcamLatheSpeed); safecall;
    function Get_FeedType: AcamLatheFeed; safecall;
    procedure Set_FeedType(pVal: AcamLatheFeed); safecall;
    function Get_Waveform: WordBool; safecall;
    procedure Set_Waveform(pVal: WordBool); safecall;
    function Get_WaveformTolerance: Double; safecall;
    procedure Set_WaveformTolerance(pVal: Double); safecall;
    function Get_WaveformLeadAngle: Double; safecall;
    procedure Set_WaveformLeadAngle(pVal: Double); safecall;
    function Get_WaveformTrailAngle: Double; safecall;
    procedure Set_WaveformTrailAngle(pVal: Double); safecall;
    function Get_WaveformExtendStartToStock: AcamLatheWaveformExtendToStock; safecall;
    procedure Set_WaveformExtendStartToStock(pVal: AcamLatheWaveformExtendToStock); safecall;
    function Get_WaveformExtendEndToStock: AcamLatheWaveformExtendToStock; safecall;
    procedure Set_WaveformExtendEndToStock(pVal: AcamLatheWaveformExtendToStock); safecall;
    function Get_WaveformStock: Single; safecall;
    procedure Set_WaveformStock(pVal: Single); safecall;
    property ToolNumber: Integer read Get_ToolNumber write Set_ToolNumber;
    property OffsetNumber: Integer read Get_OffsetNumber write Set_OffsetNumber;
    property Speed: Single read Get_Speed write Set_Speed;
    property Stock: Single read Get_Stock write Set_Stock;
    property Coolant: AcamCoolant read Get_Coolant write Set_Coolant;
    property OpNo: Smallint read Get_OpNo write Set_OpNo;
    property McComp: AcamComp read Get_McComp write Set_McComp;
    property ProcessType: Smallint read Get_ProcessType;
    property Bidirectional: WordBool read Get_Bidirectional write Set_Bidirectional;
    property DwellTime: Single read Get_DwellTime write Set_DwellTime;
    property PeckDistance: Single read Get_PeckDistance write Set_PeckDistance;
    property ThreadPitch: Single read Get_ThreadPitch write Set_ThreadPitch;
    property Attribute[const Index: WideString]: OleVariant read Get_Attribute write Set_Attribute;
    property FaceStock: Single read Get_FaceStock write Set_FaceStock;
    property DiameterStock: Single read Get_DiameterStock write Set_DiameterStock;
    property DepthOfCut: Single read Get_DepthOfCut write Set_DepthOfCut;
    property FeedInDistance: Single read Get_FeedInDistance write Set_FeedInDistance;
    property BackOffDistancePerCut: Single read Get_BackOffDistancePerCut write Set_BackOffDistancePerCut;
    property CleanProfileWithEachCut: WordBool read Get_CleanProfileWithEachCut write Set_CleanProfileWithEachCut;
    property FeedX: Single read Get_FeedX write Set_FeedX;
    property FeedXZ: Single read Get_FeedXZ write Set_FeedXZ;
    property FeedZ: Single read Get_FeedZ write Set_FeedZ;
    property Billet: IPath write Set_Billet;
    property Part: IPath write Set_Part;
    property RoughType: AcamRoughType write Set_RoughType;
    property CannedCycle: WordBool read Get_CannedCycle write Set_CannedCycle;
    property FaceDownToRad: Single read Get_FaceDownToRad write Set_FaceDownToRad;
    property OffsetForFirstCut: Single read Get_OffsetForFirstCut write Set_OffsetForFirstCut;
    property CheckClearanceAngle: WordBool read Get_CheckClearanceAngle write Set_CheckClearanceAngle;
    property PocketType: AcamTurnPocketType write Set_PocketType;
    property MoveBetweenSections: AcamMoveType write Set_MoveBetweenSections;
    property AutoLeadIn: AcamAutoLeadType write Set_AutoLeadIn;
    property AutoLeadOut: AcamAutoLeadType write Set_AutoLeadOut;
    property AutoLeadLength: Single write Set_AutoLeadLength;
    property FoulAction: AcamFoulAction write Set_FoulAction;
    property GrooveType: AcamGrooveType write Set_GrooveType;
    property GrooveProcess: AcamGrooveProcess write Set_GrooveProcess;
    property GrooveHolderClearance: Single write Set_GrooveHolderClearance;
    property StartOfHole: Single write Set_StartOfHole;
    property EndOfHole: Single write Set_EndOfHole;
    property RetractPartial: WordBool write Set_RetractPartial;
    property HoleDepthIsShoulder: WordBool write Set_HoleDepthIsShoulder;
    property StartOfTapFeed: Single write Set_StartOfTapFeed;
    property EndOfTapThread: Single write Set_EndOfTapThread;
    property TapHolderIsFloating: WordBool write Set_TapHolderIsFloating;
    property PartOffZ: Single write Set_PartOffZ;
    property PartOffFinishDiameter: Single write Set_PartOffFinishDiameter;
    property PartOffFirstDiameter: Single write Set_PartOffFirstDiameter;
    property PartOffFeedPerCent: Single write Set_PartOffFeedPerCent;
    property PartOffChamferWidth: Single write Set_PartOffChamferWidth;
    property PartOffChamferDiameter: Single write Set_PartOffChamferDiameter;
    property PartOffSideClearance: Single write Set_PartOffSideClearance;
    property PartOffMethod: AcamPartOffMethod write Set_PartOffMethod;
    property RapidOrtho: WordBool write Set_RapidOrtho;
    property LagDistanceForSecondTool: Single write Set_LagDistanceForSecondTool;
    property StockForSecondTool: Single write Set_StockForSecondTool;
    property ThreadData: ITurnThreadData read Get_ThreadData;
    property ThreadFileName: WideString write Set_ThreadFileName;
    property LiftOff: AcamMoveType read Get_LiftOff write Set_LiftOff;
    property RetractAmount: Single read Get_RetractAmount write Set_RetractAmount;
    property RoughMethod: AcamRoughMethod read Get_RoughMethod write Set_RoughMethod;
    property ToolCanReEnterProfile: WordBool read Get_ToolCanReEnterProfile write Set_ToolCanReEnterProfile;
    property PartOffSpeedPerCent: Single write Set_PartOffSpeedPerCent;
    property PartOffUsePartCatcher: WordBool write Set_PartOffUsePartCatcher;
    property AutoLeadLengthIn: Single write Set_AutoLeadLengthIn;
    property AutoLeadLengthOut: Single write Set_AutoLeadLengthOut;
    property RapidApproach: AcamPostRapidApproach write Set_RapidApproach;
    property RapidApproachSecurityZ: Single write Set_RapidApproachSecurityZ;
    property RapidApproachSecurityX: Single write Set_RapidApproachSecurityX;
    property RapidRetract: AcamPostRapidRetract write Set_RapidRetract;
    property RapidRetractSecurityZ: Single write Set_RapidRetractSecurityZ;
    property RapidRetractSecurityX: Single write Set_RapidRetractSecurityX;
    property OpGroup: Integer write Set_OpGroup;
    property GrooveData: ITurnGrooveData read Get_GrooveData;
    property AutoLeadAngleIn: Single write Set_AutoLeadAngleIn;
    property AutoLeadAngleOut: Single write Set_AutoLeadAngleOut;
    property UseEnhancedRoughDirectionMethod: WordBool write Set_UseEnhancedRoughDirectionMethod;
    property DrillRapidApproachDistance: Single read Get_DrillRapidApproachDistance write Set_DrillRapidApproachDistance;
    property DrillPeckRetractDistance: Single read Get_DrillPeckRetractDistance write Set_DrillPeckRetractDistance;
    property FeedOutDistance: Single read Get_FeedOutDistance write Set_FeedOutDistance;
    property SpeedType: AcamLatheSpeed read Get_SpeedType write Set_SpeedType;
    property FeedType: AcamLatheFeed read Get_FeedType write Set_FeedType;
    property Waveform: WordBool read Get_Waveform write Set_Waveform;
    property WaveformTolerance: Double read Get_WaveformTolerance write Set_WaveformTolerance;
    property WaveformLeadAngle: Double read Get_WaveformLeadAngle write Set_WaveformLeadAngle;
    property WaveformTrailAngle: Double read Get_WaveformTrailAngle write Set_WaveformTrailAngle;
    property WaveformExtendStartToStock: AcamLatheWaveformExtendToStock read Get_WaveformExtendStartToStock write Set_WaveformExtendStartToStock;
    property WaveformExtendEndToStock: AcamLatheWaveformExtendToStock read Get_WaveformExtendEndToStock write Set_WaveformExtendEndToStock;
    property WaveformStock: Single read Get_WaveformStock write Set_WaveformStock;
  end;

// *********************************************************************//
// DispIntf:  ITurnDataDisp
// Flags:     (5056) Dual NonExtensible OleAutomation Restricted Dispatchable
// GUID:      {DB20F6E0-A006-11D2-9909-00104B4AF281}
// *********************************************************************//
  ITurnDataDisp = dispinterface
    ['{DB20F6E0-A006-11D2-9909-00104B4AF281}']
    property ToolNumber: Integer dispid 6;
    property OffsetNumber: Integer dispid 7;
    property Speed: Single dispid 9;
    property Stock: Single dispid 12;
    property Coolant: AcamCoolant dispid 15;
    property OpNo: Smallint dispid 16;
    property McComp: AcamComp dispid 17;
    property ProcessType: Smallint readonly dispid 22;
    property Bidirectional: WordBool dispid 24;
    property DwellTime: Single dispid 34;
    property PeckDistance: Single dispid 35;
    property ThreadPitch: Single dispid 37;
    property Attribute[const Index: WideString]: OleVariant dispid 1003;
    property FaceStock: Single dispid 52;
    property DiameterStock: Single dispid 53;
    property DepthOfCut: Single dispid 54;
    property FeedInDistance: Single dispid 55;
    property BackOffDistancePerCut: Single dispid 56;
    property CleanProfileWithEachCut: WordBool dispid 57;
    property FeedX: Single dispid 58;
    property FeedXZ: Single dispid 59;
    property FeedZ: Single dispid 60;
    property Billet: IPath writeonly dispid 61;
    property Part: IPath writeonly dispid 62;
    property RoughType: AcamRoughType writeonly dispid 63;
    procedure SetToolSafePoint(Z: Double; Rad: Double); dispid 64;
    property CannedCycle: WordBool dispid 65;
    procedure SetRapidControlPoint(Z: Double; Rad: Double); dispid 66;
    procedure SetToolChangePoint(Z: Double; Rad: Double); dispid 67;
    property FaceDownToRad: Single dispid 68;
    property OffsetForFirstCut: Single dispid 69;
    property CheckClearanceAngle: WordBool dispid 70;
    property PocketType: AcamTurnPocketType writeonly dispid 71;
    procedure Rough; dispid 72;
    procedure GotoToolChangePoint; dispid 73;
    procedure Face; dispid 74;
    procedure Drill; dispid 75;
    procedure Pocket; dispid 76;
    procedure AddPartSection(const Path: IPath; StartZ: Double; StartRad: Double; EndZ: Double; 
                             EndRad: Double); dispid 77;
    procedure Finish; dispid 78;
    property MoveBetweenSections: AcamMoveType writeonly dispid 79;
    property AutoLeadIn: AcamAutoLeadType writeonly dispid 80;
    property AutoLeadOut: AcamAutoLeadType writeonly dispid 81;
    property AutoLeadLength: Single writeonly dispid 82;
    property FoulAction: AcamFoulAction writeonly dispid 83;
    property GrooveType: AcamGrooveType writeonly dispid 84;
    property GrooveProcess: AcamGrooveProcess writeonly dispid 85;
    procedure Groove; dispid 86;
    property GrooveHolderClearance: Single writeonly dispid 87;
    property StartOfHole: Single writeonly dispid 88;
    property EndOfHole: Single writeonly dispid 89;
    property RetractPartial: WordBool writeonly dispid 90;
    property HoleDepthIsShoulder: WordBool writeonly dispid 91;
    property StartOfTapFeed: Single writeonly dispid 92;
    property EndOfTapThread: Single writeonly dispid 93;
    property TapHolderIsFloating: WordBool writeonly dispid 94;
    procedure Tap; dispid 95;
    procedure SetGrooveFlatBottom(Z: Double; Rad: Double); dispid 96;
    property PartOffZ: Single writeonly dispid 97;
    property PartOffFinishDiameter: Single writeonly dispid 98;
    property PartOffFirstDiameter: Single writeonly dispid 99;
    property PartOffFeedPerCent: Single writeonly dispid 100;
    property PartOffChamferWidth: Single writeonly dispid 101;
    property PartOffChamferDiameter: Single writeonly dispid 102;
    property PartOffSideClearance: Single writeonly dispid 103;
    property PartOffMethod: AcamPartOffMethod writeonly dispid 104;
    procedure PartOff; dispid 105;
    function GetAttributeCount: Integer; dispid 106;
    function GetAttributeName(Index: Integer): WideString; dispid 107;
    property RapidOrtho: WordBool writeonly dispid 108;
    procedure SetToolChangePointForTurret(Z: Double; Rad: Double; Turret: AcamLatheTurret; 
                                          Station: AcamLatheStation); dispid 109;
    procedure SetSyncPoints(const Path1: IPath; Z1: Double; Rad1: Double; const Path2: IPath; 
                            Z2: Double; Rad2: Double); dispid 110;
    property LagDistanceForSecondTool: Single writeonly dispid 111;
    procedure BalancedRough; dispid 112;
    procedure BalancedFinish; dispid 113;
    property StockForSecondTool: Single writeonly dispid 114;
    procedure DeleteAttribute(const Index: WideString); dispid 115;
    property ThreadData: ITurnThreadData readonly dispid 116;
    property ThreadFileName: WideString writeonly dispid 117;
    procedure Thread; dispid 118;
    function ManualToolPath(StartZ: Double; StartRad: Double): ITurnManualToolPath; dispid 119;
    function GetToolChangePointForTurret(Turret: AcamLatheTurret; Station: AcamLatheStation; 
                                         out Z: Double; out Rad: Double): WordBool; dispid 120;
    property LiftOff: AcamMoveType dispid 121;
    property RetractAmount: Single dispid 122;
    property RoughMethod: AcamRoughMethod dispid 123;
    property ToolCanReEnterProfile: WordBool dispid 124;
    property PartOffSpeedPerCent: Single writeonly dispid 125;
    property PartOffUsePartCatcher: WordBool writeonly dispid 126;
    property AutoLeadLengthIn: Single writeonly dispid 127;
    property AutoLeadLengthOut: Single writeonly dispid 128;
    property RapidApproach: AcamPostRapidApproach writeonly dispid 129;
    property RapidApproachSecurityZ: Single writeonly dispid 130;
    property RapidApproachSecurityX: Single writeonly dispid 131;
    property RapidRetract: AcamPostRapidRetract writeonly dispid 132;
    property RapidRetractSecurityZ: Single writeonly dispid 133;
    property RapidRetractSecurityX: Single writeonly dispid 134;
    property OpGroup: Integer writeonly dispid 135;
    property GrooveData: ITurnGrooveData readonly dispid 136;
    property AutoLeadAngleIn: Single writeonly dispid 137;
    property AutoLeadAngleOut: Single writeonly dispid 138;
    property UseEnhancedRoughDirectionMethod: WordBool writeonly dispid 139;
    property DrillRapidApproachDistance: Single dispid 140;
    property DrillPeckRetractDistance: Single dispid 141;
    property FeedOutDistance: Single dispid 142;
    property SpeedType: AcamLatheSpeed dispid 143;
    property FeedType: AcamLatheFeed dispid 144;
    property Waveform: WordBool dispid 145;
    property WaveformTolerance: Double dispid 146;
    property WaveformLeadAngle: Double dispid 147;
    property WaveformTrailAngle: Double dispid 148;
    property WaveformExtendStartToStock: AcamLatheWaveformExtendToStock dispid 149;
    property WaveformExtendEndToStock: AcamLatheWaveformExtendToStock dispid 150;
    property WaveformStock: Single dispid 151;
  end;

// *********************************************************************//
// Interface: ITurnThreadData
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {9FE24212-3F47-49CB-8B12-5AFC3108778A}
// *********************************************************************//
  ITurnThreadData = interface(IDispatch)
    ['{9FE24212-3F47-49CB-8B12-5AFC3108778A}']
    function Get_NumberOfStarts: Integer; safecall;
    procedure Set_NumberOfStarts(pVal: Integer); safecall;
    function Get_AccelerationDistance: Single; safecall;
    procedure Set_AccelerationDistance(pVal: Single); safecall;
    function Get_NumberOfPasses: Integer; safecall;
    procedure Set_NumberOfPasses(pVal: Integer); safecall;
    function Get_NumberOfSpringPasses: Integer; safecall;
    procedure Set_NumberOfSpringPasses(pVal: Integer); safecall;
    function Get_LeadIn: AcamThreadLead; safecall;
    procedure Set_LeadIn(pVal: AcamThreadLead); safecall;
    function Get_LeadOut: AcamThreadLead; safecall;
    procedure Set_LeadOut(pVal: AcamThreadLead); safecall;
    function Get_Hand: AcamThreadHand; safecall;
    procedure Set_Hand(pVal: AcamThreadHand); safecall;
    function Get_CutType: AcamThreadCutType; safecall;
    procedure Set_CutType(pVal: AcamThreadCutType); safecall;
    function Get_InFeed: AcamThreadInFeed; safecall;
    procedure Set_InFeed(pVal: AcamThreadInFeed); safecall;
    function Get_Direction: AcamThreadDirection; safecall;
    procedure Set_Direction(pVal: AcamThreadDirection); safecall;
    function Get_RapidDistanceAbovePart: Double; safecall;
    procedure Set_RapidDistanceAbovePart(pVal: Double); safecall;
    property NumberOfStarts: Integer read Get_NumberOfStarts write Set_NumberOfStarts;
    property AccelerationDistance: Single read Get_AccelerationDistance write Set_AccelerationDistance;
    property NumberOfPasses: Integer read Get_NumberOfPasses write Set_NumberOfPasses;
    property NumberOfSpringPasses: Integer read Get_NumberOfSpringPasses write Set_NumberOfSpringPasses;
    property LeadIn: AcamThreadLead read Get_LeadIn write Set_LeadIn;
    property LeadOut: AcamThreadLead read Get_LeadOut write Set_LeadOut;
    property Hand: AcamThreadHand read Get_Hand write Set_Hand;
    property CutType: AcamThreadCutType read Get_CutType write Set_CutType;
    property InFeed: AcamThreadInFeed read Get_InFeed write Set_InFeed;
    property Direction: AcamThreadDirection read Get_Direction write Set_Direction;
    property RapidDistanceAbovePart: Double read Get_RapidDistanceAbovePart write Set_RapidDistanceAbovePart;
  end;

// *********************************************************************//
// DispIntf:  ITurnThreadDataDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {9FE24212-3F47-49CB-8B12-5AFC3108778A}
// *********************************************************************//
  ITurnThreadDataDisp = dispinterface
    ['{9FE24212-3F47-49CB-8B12-5AFC3108778A}']
    property NumberOfStarts: Integer dispid 1;
    property AccelerationDistance: Single dispid 2;
    property NumberOfPasses: Integer dispid 3;
    property NumberOfSpringPasses: Integer dispid 4;
    property LeadIn: AcamThreadLead dispid 5;
    property LeadOut: AcamThreadLead dispid 6;
    property Hand: AcamThreadHand dispid 7;
    property CutType: AcamThreadCutType dispid 8;
    property InFeed: AcamThreadInFeed dispid 9;
    property Direction: AcamThreadDirection dispid 10;
    property RapidDistanceAbovePart: Double dispid 11;
  end;

// *********************************************************************//
// Interface: ITurnManualToolPath
// Flags:     (5056) Dual NonExtensible OleAutomation Restricted Dispatchable
// GUID:      {97A5991D-EAAF-42F7-B4DC-D28414EB9BA6}
// *********************************************************************//
  ITurnManualToolPath = interface(IDispatch)
    ['{97A5991D-EAAF-42F7-B4DC-D28414EB9BA6}']
    procedure AddLine(Z: Double; Rad: Double); safecall;
    procedure AddRapid(Z: Double; Rad: Double); safecall;
    procedure AddArcPointRadius(Z: Double; Rad: Double; Radius: Double; CW: WordBool; 
                                Over180: WordBool); safecall;
    procedure AddArc2Point(Z2: Double; Rad2: Double; Z3: Double; Rad3: Double); safecall;
    procedure AddTanArcPoint(Z: Double; Rad: Double); safecall;
    procedure AddArcPointCenter(Z: Double; Rad: Double; ZCen: Double; RadCen: Double; CW: WordBool); safecall;
    procedure AddArcCenterIncludedAngle(ZCen: Double; RadCen: Double; Angle: Double); safecall;
    function Finish: IPaths; safecall;
  end;

// *********************************************************************//
// DispIntf:  ITurnManualToolPathDisp
// Flags:     (5056) Dual NonExtensible OleAutomation Restricted Dispatchable
// GUID:      {97A5991D-EAAF-42F7-B4DC-D28414EB9BA6}
// *********************************************************************//
  ITurnManualToolPathDisp = dispinterface
    ['{97A5991D-EAAF-42F7-B4DC-D28414EB9BA6}']
    procedure AddLine(Z: Double; Rad: Double); dispid 1;
    procedure AddRapid(Z: Double; Rad: Double); dispid 3;
    procedure AddArcPointRadius(Z: Double; Rad: Double; Radius: Double; CW: WordBool; 
                                Over180: WordBool); dispid 5;
    procedure AddArc2Point(Z2: Double; Rad2: Double; Z3: Double; Rad3: Double); dispid 7;
    procedure AddTanArcPoint(Z: Double; Rad: Double); dispid 9;
    procedure AddArcPointCenter(Z: Double; Rad: Double; ZCen: Double; RadCen: Double; CW: WordBool); dispid 11;
    procedure AddArcCenterIncludedAngle(ZCen: Double; RadCen: Double; Angle: Double); dispid 13;
    function Finish: IPaths; dispid 15;
  end;

// *********************************************************************//
// Interface: ITurnGrooveData
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {09F043B0-E2F6-4AEF-90D0-5D4AB7733C33}
// *********************************************************************//
  ITurnGrooveData = interface(IDispatch)
    ['{09F043B0-E2F6-4AEF-90D0-5D4AB7733C33}']
    function Get_Rough: acamGrooveROUGH; safecall;
    procedure Set_Rough(pVal: acamGrooveROUGH); safecall;
    function Get_Start: AcamGrooveStart; safecall;
    procedure Set_Start(pVal: AcamGrooveStart); safecall;
    function Get_CleanProfileWithEachCut: WordBool; safecall;
    procedure Set_CleanProfileWithEachCut(pVal: WordBool); safecall;
    function Get_SemiFinish: WordBool; safecall;
    procedure Set_SemiFinish(pVal: WordBool); safecall;
    function Get_Finish: WordBool; safecall;
    procedure Set_Finish(pVal: WordBool); safecall;
    function Get_RapidFeedRate: Single; safecall;
    procedure Set_RapidFeedRate(pVal: Single); safecall;
    function Get_MaximumError: Single; safecall;
    procedure Set_MaximumError(pVal: Single); safecall;
    function Get_VariableWidthOfCut: WordBool; safecall;
    procedure Set_VariableWidthOfCut(pVal: WordBool); safecall;
    function Get_PeckDecreasingFactor: Single; safecall;
    procedure Set_PeckDecreasingFactor(pVal: Single); safecall;
    function Get_MinimumPeck: Single; safecall;
    procedure Set_MinimumPeck(pVal: Single); safecall;
    function Get_CuttingOrder: AcamPocketOrder; safecall;
    procedure Set_CuttingOrder(pVal: AcamPocketOrder); safecall;
    function Get_SemiFinishData: ITurnGrooveFinishData; safecall;
    function Get_FinishData: ITurnGrooveFinishData; safecall;
    function Get_PeckRetractAmount: Single; safecall;
    procedure Set_PeckRetractAmount(pVal: Single); safecall;
    function Get_WidthOfCutMethod: AcamGrooveWidthOfCutMethod; safecall;
    procedure Set_WidthOfCutMethod(pVal: AcamGrooveWidthOfCutMethod); safecall;
    property Rough: acamGrooveROUGH read Get_Rough write Set_Rough;
    property Start: AcamGrooveStart read Get_Start write Set_Start;
    property CleanProfileWithEachCut: WordBool read Get_CleanProfileWithEachCut write Set_CleanProfileWithEachCut;
    property SemiFinish: WordBool read Get_SemiFinish write Set_SemiFinish;
    property Finish: WordBool read Get_Finish write Set_Finish;
    property RapidFeedRate: Single read Get_RapidFeedRate write Set_RapidFeedRate;
    property MaximumError: Single read Get_MaximumError write Set_MaximumError;
    property VariableWidthOfCut: WordBool read Get_VariableWidthOfCut write Set_VariableWidthOfCut;
    property PeckDecreasingFactor: Single read Get_PeckDecreasingFactor write Set_PeckDecreasingFactor;
    property MinimumPeck: Single read Get_MinimumPeck write Set_MinimumPeck;
    property CuttingOrder: AcamPocketOrder read Get_CuttingOrder write Set_CuttingOrder;
    property SemiFinishData: ITurnGrooveFinishData read Get_SemiFinishData;
    property FinishData: ITurnGrooveFinishData read Get_FinishData;
    property PeckRetractAmount: Single read Get_PeckRetractAmount write Set_PeckRetractAmount;
    property WidthOfCutMethod: AcamGrooveWidthOfCutMethod read Get_WidthOfCutMethod write Set_WidthOfCutMethod;
  end;

// *********************************************************************//
// DispIntf:  ITurnGrooveDataDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {09F043B0-E2F6-4AEF-90D0-5D4AB7733C33}
// *********************************************************************//
  ITurnGrooveDataDisp = dispinterface
    ['{09F043B0-E2F6-4AEF-90D0-5D4AB7733C33}']
    property Rough: acamGrooveROUGH dispid 1;
    property Start: AcamGrooveStart dispid 2;
    property CleanProfileWithEachCut: WordBool dispid 3;
    property SemiFinish: WordBool dispid 4;
    property Finish: WordBool dispid 5;
    property RapidFeedRate: Single dispid 6;
    property MaximumError: Single dispid 7;
    property VariableWidthOfCut: WordBool dispid 8;
    property PeckDecreasingFactor: Single dispid 9;
    property MinimumPeck: Single dispid 10;
    property CuttingOrder: AcamPocketOrder dispid 11;
    property SemiFinishData: ITurnGrooveFinishData readonly dispid 12;
    property FinishData: ITurnGrooveFinishData readonly dispid 13;
    property PeckRetractAmount: Single dispid 14;
    property WidthOfCutMethod: AcamGrooveWidthOfCutMethod dispid 15;
  end;

// *********************************************************************//
// Interface: ITurnGrooveFinishData
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {4490A249-3F48-4F6C-A71B-192BCF086262}
// *********************************************************************//
  ITurnGrooveFinishData = interface(IDispatch)
    ['{4490A249-3F48-4F6C-A71B-192BCF086262}']
    function Get_LeadSide1: WordBool; safecall;
    procedure Set_LeadSide1(pVal: WordBool); safecall;
    function Get_LeadSide2: WordBool; safecall;
    procedure Set_LeadSide2(pVal: WordBool); safecall;
    function Get_LeadInLength1: Single; safecall;
    procedure Set_LeadInLength1(pVal: Single); safecall;
    function Get_LeadOutLength1: Single; safecall;
    procedure Set_LeadOutLength1(pVal: Single); safecall;
    function Get_LeadInLength2: Single; safecall;
    procedure Set_LeadInLength2(pVal: Single); safecall;
    function Get_LeadOutLength2: Single; safecall;
    procedure Set_LeadOutLength2(pVal: Single); safecall;
    function Get_Stock: Single; safecall;
    procedure Set_Stock(pVal: Single); safecall;
    function Get_MinimumOverlap: Single; safecall;
    procedure Set_MinimumOverlap(pVal: Single); safecall;
    function Get_UseBothProgPoints: WordBool; safecall;
    procedure Set_UseBothProgPoints(pVal: WordBool); safecall;
    function Get_UseMcComp: WordBool; safecall;
    procedure Set_UseMcComp(pVal: WordBool); safecall;
    property LeadSide1: WordBool read Get_LeadSide1 write Set_LeadSide1;
    property LeadSide2: WordBool read Get_LeadSide2 write Set_LeadSide2;
    property LeadInLength1: Single read Get_LeadInLength1 write Set_LeadInLength1;
    property LeadOutLength1: Single read Get_LeadOutLength1 write Set_LeadOutLength1;
    property LeadInLength2: Single read Get_LeadInLength2 write Set_LeadInLength2;
    property LeadOutLength2: Single read Get_LeadOutLength2 write Set_LeadOutLength2;
    property Stock: Single read Get_Stock write Set_Stock;
    property MinimumOverlap: Single read Get_MinimumOverlap write Set_MinimumOverlap;
    property UseBothProgPoints: WordBool read Get_UseBothProgPoints write Set_UseBothProgPoints;
    property UseMcComp: WordBool read Get_UseMcComp write Set_UseMcComp;
  end;

// *********************************************************************//
// DispIntf:  ITurnGrooveFinishDataDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {4490A249-3F48-4F6C-A71B-192BCF086262}
// *********************************************************************//
  ITurnGrooveFinishDataDisp = dispinterface
    ['{4490A249-3F48-4F6C-A71B-192BCF086262}']
    property LeadSide1: WordBool dispid 1;
    property LeadSide2: WordBool dispid 2;
    property LeadInLength1: Single dispid 3;
    property LeadOutLength1: Single dispid 4;
    property LeadInLength2: Single dispid 5;
    property LeadOutLength2: Single dispid 6;
    property Stock: Single dispid 7;
    property MinimumOverlap: Single dispid 8;
    property UseBothProgPoints: WordBool dispid 9;
    property UseMcComp: WordBool dispid 10;
  end;

// *********************************************************************//
// Interface: IGeoBitmap
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {9907F5FB-BB73-415F-82C5-423945E70F89}
// *********************************************************************//
  IGeoBitmap = interface(IDispatch)
    ['{9907F5FB-BB73-415F-82C5-423945E70F89}']
    function Get_HBITMAP: Integer; safecall;
    function Get_OriginalFileName: WideString; safecall;
    function Get_ActualFileName: WideString; safecall;
    function Get_Width: Integer; safecall;
    function Get_Height: Integer; safecall;
    function Get_HorizontalResolution: Single; safecall;
    function Get_VerticalResolution: Single; safecall;
    property HBITMAP: Integer read Get_HBITMAP;
    property OriginalFileName: WideString read Get_OriginalFileName;
    property ActualFileName: WideString read Get_ActualFileName;
    property Width: Integer read Get_Width;
    property Height: Integer read Get_Height;
    property HorizontalResolution: Single read Get_HorizontalResolution;
    property VerticalResolution: Single read Get_VerticalResolution;
  end;

// *********************************************************************//
// DispIntf:  IGeoBitmapDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {9907F5FB-BB73-415F-82C5-423945E70F89}
// *********************************************************************//
  IGeoBitmapDisp = dispinterface
    ['{9907F5FB-BB73-415F-82C5-423945E70F89}']
    property HBITMAP: Integer readonly dispid 1;
    property OriginalFileName: WideString readonly dispid 2;
    property ActualFileName: WideString readonly dispid 3;
    property Width: Integer readonly dispid 4;
    property Height: Integer readonly dispid 5;
    property HorizontalResolution: Single readonly dispid 6;
    property VerticalResolution: Single readonly dispid 7;
  end;

// *********************************************************************//
// Interface: IPolyLine
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {2EBF8F66-48A8-11D2-9872-00104B4AF281}
// *********************************************************************//
  IPolyLine = interface(IDispatch)
    ['{2EBF8F66-48A8-11D2-9872-00104B4AF281}']
    procedure AddLine(X: Double; Y: Double; Z: Double); safecall;
    function Finish: IPath; safecall;
  end;

// *********************************************************************//
// DispIntf:  IPolyLineDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {2EBF8F66-48A8-11D2-9872-00104B4AF281}
// *********************************************************************//
  IPolyLineDisp = dispinterface
    ['{2EBF8F66-48A8-11D2-9872-00104B4AF281}']
    procedure AddLine(X: Double; Y: Double; Z: Double); dispid 1;
    function Finish: IPath; dispid 2;
  end;

// *********************************************************************//
// Interface: IGeo2D
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {2EBF8F62-48A8-11D2-9872-00104B4AF281}
// *********************************************************************//
  IGeo2D = interface(IDispatch)
    ['{2EBF8F62-48A8-11D2-9872-00104B4AF281}']
    procedure AddLine(X: Double; Y: Double); safecall;
    function Finish: IPath; safecall;
    procedure AddArcPointRadius(X: Double; Y: Double; Radius: Double; CW: WordBool; 
                                Over180: WordBool); safecall;
    procedure AddArc2Point(X2: Double; Y2: Double; X3: Double; Y3: Double); safecall;
    procedure AddTanArcPoint(X: Double; Y: Double); safecall;
    procedure AddArcPointCenter(X: Double; Y: Double; XCen: Double; YCen: Double; CW: WordBool); safecall;
    function CloseAndFinishLine: IPath; safecall;
    function CloseAndFinishTanArc: IPath; safecall;
    procedure AddArcCenterIncludedAngle(XCen: Double; YCen: Double; Angle: Double); safecall;
    procedure AddPath(const pVal: IPath); safecall;
  end;

// *********************************************************************//
// DispIntf:  IGeo2DDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {2EBF8F62-48A8-11D2-9872-00104B4AF281}
// *********************************************************************//
  IGeo2DDisp = dispinterface
    ['{2EBF8F62-48A8-11D2-9872-00104B4AF281}']
    procedure AddLine(X: Double; Y: Double); dispid 1;
    function Finish: IPath; dispid 2;
    procedure AddArcPointRadius(X: Double; Y: Double; Radius: Double; CW: WordBool; 
                                Over180: WordBool); dispid 3;
    procedure AddArc2Point(X2: Double; Y2: Double; X3: Double; Y3: Double); dispid 4;
    procedure AddTanArcPoint(X: Double; Y: Double); dispid 5;
    procedure AddArcPointCenter(X: Double; Y: Double; XCen: Double; YCen: Double; CW: WordBool); dispid 6;
    function CloseAndFinishLine: IPath; dispid 7;
    function CloseAndFinishTanArc: IPath; dispid 8;
    procedure AddArcCenterIncludedAngle(XCen: Double; YCen: Double; Angle: Double); dispid 9;
    procedure AddPath(const pVal: IPath); dispid 10;
  end;

// *********************************************************************//
// Interface: IGeoCad
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {2EBF8F64-48A8-11D2-9872-00104B4AF281}
// *********************************************************************//
  IGeoCad = interface(IDispatch)
    ['{2EBF8F64-48A8-11D2-9872-00104B4AF281}']
    procedure AddLine(X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; Z2: Double); safecall;
    procedure AddArc(CenX: Double; CenY: Double; CenZ: Double; AxisX: Double; AxisY: Double; 
                     AxisZ: Double; X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                     Z2: Double); safecall;
    function Finish: IPaths; safecall;
    function Finish2DLinesOnly(Tol: Double): IPaths; safecall;
    procedure AddLineWithAttribute(X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                                   Z2: Double; const AttributeName: WideString; 
                                   AttributeValue: OleVariant); safecall;
    procedure AddArcWithAttribute(CenX: Double; CenY: Double; CenZ: Double; AxisX: Double; 
                                  AxisY: Double; AxisZ: Double; X1: Double; Y1: Double; Z1: Double; 
                                  X2: Double; Y2: Double; Z2: Double; 
                                  const AttributeName: WideString; AttributeValue: OleVariant); safecall;
    procedure SetCadInputSettings(const DP: IDispatch); safecall;
  end;

// *********************************************************************//
// DispIntf:  IGeoCadDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {2EBF8F64-48A8-11D2-9872-00104B4AF281}
// *********************************************************************//
  IGeoCadDisp = dispinterface
    ['{2EBF8F64-48A8-11D2-9872-00104B4AF281}']
    procedure AddLine(X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; Z2: Double); dispid 1;
    procedure AddArc(CenX: Double; CenY: Double; CenZ: Double; AxisX: Double; AxisY: Double; 
                     AxisZ: Double; X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                     Z2: Double); dispid 2;
    function Finish: IPaths; dispid 3;
    function Finish2DLinesOnly(Tol: Double): IPaths; dispid 4;
    procedure AddLineWithAttribute(X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                                   Z2: Double; const AttributeName: WideString; 
                                   AttributeValue: OleVariant); dispid 5;
    procedure AddArcWithAttribute(CenX: Double; CenY: Double; CenZ: Double; AxisX: Double; 
                                  AxisY: Double; AxisZ: Double; X1: Double; Y1: Double; Z1: Double; 
                                  X2: Double; Y2: Double; Z2: Double; 
                                  const AttributeName: WideString; AttributeValue: OleVariant); dispid 6;
    procedure SetCadInputSettings(const DP: IDispatch); dispid 7;
  end;

// *********************************************************************//
// Interface: IMaterial
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {2EBF8F6A-48A8-11D2-9872-00104B4AF281}
// *********************************************************************//
  IMaterial = interface(IDispatch)
    ['{2EBF8F6A-48A8-11D2-9872-00104B4AF281}']
    function Get_Name: WideString; safecall;
    procedure Set_Name(const pVal: WideString); safecall;
    function Get_Inch: WordBool; safecall;
    procedure Set_Inch(pVal: WordBool); safecall;
    function Get_Speed: Single; safecall;
    procedure Set_Speed(pVal: Single); safecall;
    function Get_KFactor: Single; safecall;
    procedure Set_KFactor(pVal: Single); safecall;
    function Get_Note(i: Smallint): WideString; safecall;
    procedure Set_Note(i: Smallint; const pVal: WideString); safecall;
    property Name: WideString read Get_Name write Set_Name;
    property Inch: WordBool read Get_Inch write Set_Inch;
    property Speed: Single read Get_Speed write Set_Speed;
    property KFactor: Single read Get_KFactor write Set_KFactor;
    property Note[i: Smallint]: WideString read Get_Note write Set_Note;
  end;

// *********************************************************************//
// DispIntf:  IMaterialDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {2EBF8F6A-48A8-11D2-9872-00104B4AF281}
// *********************************************************************//
  IMaterialDisp = dispinterface
    ['{2EBF8F6A-48A8-11D2-9872-00104B4AF281}']
    property Name: WideString dispid 1;
    property Inch: WordBool dispid 2;
    property Speed: Single dispid 3;
    property KFactor: Single dispid 4;
    property Note[i: Smallint]: WideString dispid 5;
  end;

// *********************************************************************//
// Interface: IMaterials
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {7510A510-7DAC-11D2-98CC-00104B4AF281}
// *********************************************************************//
  IMaterials = interface(IDispatch)
    ['{7510A510-7DAC-11D2-98CC-00104B4AF281}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: Integer): IMaterial; safecall;
    function Get_Count: Integer; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
  end;

// *********************************************************************//
// DispIntf:  IMaterialsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {7510A510-7DAC-11D2-98CC-00104B4AF281}
// *********************************************************************//
  IMaterialsDisp = dispinterface
    ['{7510A510-7DAC-11D2-98CC-00104B4AF281}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: Integer): IMaterial; dispid 0;
    property Count: Integer readonly dispid 1;
  end;

// *********************************************************************//
// Interface: IWorkPlanes
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {77E7C430-8777-11D2-98D8-00104B4AF281}
// *********************************************************************//
  IWorkPlanes = interface(IDispatch)
    ['{77E7C430-8777-11D2-98D8-00104B4AF281}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: OleVariant): IWorkPlane; safecall;
    function Get_Count: Integer; safecall;
    procedure DeleteEmpty; safecall;
    procedure Order(const Paths: IPaths); safecall;
    function Get_Drawing: IDrawing; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
    property Drawing: IDrawing read Get_Drawing;
  end;

// *********************************************************************//
// DispIntf:  IWorkPlanesDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {77E7C430-8777-11D2-98D8-00104B4AF281}
// *********************************************************************//
  IWorkPlanesDisp = dispinterface
    ['{77E7C430-8777-11D2-98D8-00104B4AF281}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: OleVariant): IWorkPlane; dispid 0;
    property Count: Integer readonly dispid 1;
    procedure DeleteEmpty; dispid 2;
    procedure Order(const Paths: IPaths); dispid 3;
    property Drawing: IDrawing readonly dispid 4;
  end;

// *********************************************************************//
// Interface: ILayers
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {77E7C432-8777-11D2-98D8-00104B4AF281}
// *********************************************************************//
  ILayers = interface(IDispatch)
    ['{77E7C432-8777-11D2-98D8-00104B4AF281}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: OleVariant): ILayer; safecall;
    function Get_Count: Integer; safecall;
    function Get_Drawing: IDrawing; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
    property Drawing: IDrawing read Get_Drawing;
  end;

// *********************************************************************//
// DispIntf:  ILayersDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {77E7C432-8777-11D2-98D8-00104B4AF281}
// *********************************************************************//
  ILayersDisp = dispinterface
    ['{77E7C432-8777-11D2-98D8-00104B4AF281}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: OleVariant): ILayer; dispid 0;
    property Count: Integer readonly dispid 1;
    property Drawing: IDrawing readonly dispid 2;
  end;

// *********************************************************************//
// Interface: IOperations
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {31C27FD6-AA56-11D2-991A-00104B4AF281}
// *********************************************************************//
  IOperations = interface(IDispatch)
    ['{31C27FD6-AA56-11D2-991A-00104B4AF281}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: Integer): IOperation; safecall;
    function Get_Count: Integer; safecall;
    procedure Renumber(OperationNumber: Integer; NewNumber: Integer; Action: AcamOpRenumberAction); safecall;
    procedure OrderAll; safecall;
    procedure StartResequence; safecall;
    procedure FinishResequence; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
  end;

// *********************************************************************//
// DispIntf:  IOperationsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {31C27FD6-AA56-11D2-991A-00104B4AF281}
// *********************************************************************//
  IOperationsDisp = dispinterface
    ['{31C27FD6-AA56-11D2-991A-00104B4AF281}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: Integer): IOperation; dispid 0;
    property Count: Integer readonly dispid 1;
    procedure Renumber(OperationNumber: Integer; NewNumber: Integer; Action: AcamOpRenumberAction); dispid 2;
    procedure OrderAll; dispid 3;
    procedure StartResequence; dispid 4;
    procedure FinishResequence; dispid 5;
  end;

// *********************************************************************//
// Interface: IOperation
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {31C27FD0-AA56-11D2-991A-00104B4AF281}
// *********************************************************************//
  IOperation = interface(IDispatch)
    ['{31C27FD0-AA56-11D2-991A-00104B4AF281}']
    function Get_Number: Integer; safecall;
    function Get_SubOperations: ISubOperations; safecall;
    function Get_Visible: WordBool; safecall;
    procedure Set_Visible(pVal: WordBool); safecall;
    function Get_Tool: IMillTool; safecall;
    function Get_OriginalNumber: Integer; safecall;
    procedure Delete; safecall;
    procedure OrderToolPaths(const FirstPath: IPath); safecall;
    function Get_SequenceNumber: Integer; safecall;
    procedure Set_NewSequenceNumber(Param1: Integer); safecall;
    procedure SaveAsStyle(const FileName: WideString; SaveUserLayer: WordBool); safecall;
    property Number: Integer read Get_Number;
    property SubOperations: ISubOperations read Get_SubOperations;
    property Visible: WordBool read Get_Visible write Set_Visible;
    property Tool: IMillTool read Get_Tool;
    property OriginalNumber: Integer read Get_OriginalNumber;
    property SequenceNumber: Integer read Get_SequenceNumber;
    property NewSequenceNumber: Integer write Set_NewSequenceNumber;
  end;

// *********************************************************************//
// DispIntf:  IOperationDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {31C27FD0-AA56-11D2-991A-00104B4AF281}
// *********************************************************************//
  IOperationDisp = dispinterface
    ['{31C27FD0-AA56-11D2-991A-00104B4AF281}']
    property Number: Integer readonly dispid 1;
    property SubOperations: ISubOperations readonly dispid 2;
    property Visible: WordBool dispid 3;
    property Tool: IMillTool readonly dispid 4;
    property OriginalNumber: Integer readonly dispid 5;
    procedure Delete; dispid 6;
    procedure OrderToolPaths(const FirstPath: IPath); dispid 7;
    property SequenceNumber: Integer readonly dispid 15;
    property NewSequenceNumber: Integer writeonly dispid 16;
    procedure SaveAsStyle(const FileName: WideString; SaveUserLayer: WordBool); dispid 17;
  end;

// *********************************************************************//
// Interface: ISubOperations
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {31C27FD4-AA56-11D2-991A-00104B4AF281}
// *********************************************************************//
  ISubOperations = interface(IDispatch)
    ['{31C27FD4-AA56-11D2-991A-00104B4AF281}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: Integer): ISubOperation; safecall;
    function Get_Count: Integer; safecall;
    procedure MoveLastSubOpToNewOp; safecall;
    procedure MoveFirstSubOpToNewOp; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
  end;

// *********************************************************************//
// DispIntf:  ISubOperationsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {31C27FD4-AA56-11D2-991A-00104B4AF281}
// *********************************************************************//
  ISubOperationsDisp = dispinterface
    ['{31C27FD4-AA56-11D2-991A-00104B4AF281}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: Integer): ISubOperation; dispid 0;
    property Count: Integer readonly dispid 1;
    procedure MoveLastSubOpToNewOp; dispid 2;
    procedure MoveFirstSubOpToNewOp; dispid 3;
  end;

// *********************************************************************//
// Interface: ISubOperation
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {31C27FD2-AA56-11D2-991A-00104B4AF281}
// *********************************************************************//
  ISubOperation = interface(IDispatch)
    ['{31C27FD2-AA56-11D2-991A-00104B4AF281}']
    function Get_Number: Integer; safecall;
    function Get_ToolPaths: IPaths; safecall;
    function Get_Visible: WordBool; safecall;
    procedure Set_Visible(pVal: WordBool); safecall;
    function Get_Name: WideString; safecall;
    procedure Delete; safecall;
    function GetMillData: IMillData; safecall;
    procedure SetMillData(const MD: IMillData); safecall;
    function Get_Geometries: IPaths; safecall;
    function GetLaserData: ILaserData; safecall;
    procedure SetLaserData(const LD: ILaserData); safecall;
    function Get_Time: Double; safecall;
    function Get_FeedDistance: Double; safecall;
    function Get_Tool: IMillTool; safecall;
    procedure Set_Tool(const pVal: IMillTool); safecall;
    procedure OrderToolPaths(const FirstPath: IPath); safecall;
    function Get_OpGroup: Integer; safecall;
    procedure Set_OpGroup(pVal: Integer); safecall;
    function GetQuickEditMillData: IMillData; safecall;
    procedure SetQuickEditMillData(const MD: IMillData); safecall;
    function GetQuickEditTurnData: ITurnData; safecall;
    procedure SetQuickEditTurnData(const MD: ITurnData); safecall;
    function CopyOperation: IMillData; safecall;
    function MoveToOwnOperation(const Geometry: IDispatch): IMillData; safecall;
    procedure Set_HideInOperationsList(pVal: WordBool); safecall;
    function Get_HideInOperationsList: WordBool; safecall;
    procedure Set_NeedsUpdate(pVal: WordBool); safecall;
    function Get_NeedsUpdate: WordBool; safecall;
    procedure ChangeTurret; safecall;
    procedure ChangeStation; safecall;
    procedure SetAttribute(const Name: WideString; Value: OleVariant); safecall;
    procedure DeleteAttribute(const Name: WideString); safecall;
    procedure EditRapidApproach(newVal: AcamPostRapidApproach); safecall;
    procedure EditRapidRetract(newVal: AcamPostRapidRetract); safecall;
    function GetChildOperations: ISubOperations; safecall;
    function GetWireData: IWireData; safecall;
    procedure SetWireData(const WD: IWireData); safecall;
    function Get_PartialGeometries: IPaths; safecall;
    procedure SaveAsStyle(const FileName: WideString; SaveUserLayer: WordBool); safecall;
    property Number: Integer read Get_Number;
    property ToolPaths: IPaths read Get_ToolPaths;
    property Visible: WordBool read Get_Visible write Set_Visible;
    property Name: WideString read Get_Name;
    property Geometries: IPaths read Get_Geometries;
    property Time: Double read Get_Time;
    property FeedDistance: Double read Get_FeedDistance;
    property Tool: IMillTool read Get_Tool write Set_Tool;
    property OpGroup: Integer read Get_OpGroup write Set_OpGroup;
    property HideInOperationsList: WordBool read Get_HideInOperationsList write Set_HideInOperationsList;
    property NeedsUpdate: WordBool read Get_NeedsUpdate write Set_NeedsUpdate;
    property PartialGeometries: IPaths read Get_PartialGeometries;
  end;

// *********************************************************************//
// DispIntf:  ISubOperationDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {31C27FD2-AA56-11D2-991A-00104B4AF281}
// *********************************************************************//
  ISubOperationDisp = dispinterface
    ['{31C27FD2-AA56-11D2-991A-00104B4AF281}']
    property Number: Integer readonly dispid 1;
    property ToolPaths: IPaths readonly dispid 2;
    property Visible: WordBool dispid 3;
    property Name: WideString readonly dispid 4;
    procedure Delete; dispid 5;
    function GetMillData: IMillData; dispid 6;
    procedure SetMillData(const MD: IMillData); dispid 7;
    property Geometries: IPaths readonly dispid 8;
    function GetLaserData: ILaserData; dispid 9;
    procedure SetLaserData(const LD: ILaserData); dispid 10;
    property Time: Double readonly dispid 11;
    property FeedDistance: Double readonly dispid 12;
    property Tool: IMillTool dispid 13;
    procedure OrderToolPaths(const FirstPath: IPath); dispid 14;
    property OpGroup: Integer dispid 15;
    function GetQuickEditMillData: IMillData; dispid 16;
    procedure SetQuickEditMillData(const MD: IMillData); dispid 17;
    function GetQuickEditTurnData: ITurnData; dispid 18;
    procedure SetQuickEditTurnData(const MD: ITurnData); dispid 19;
    function CopyOperation: IMillData; dispid 20;
    function MoveToOwnOperation(const Geometry: IDispatch): IMillData; dispid 21;
    property HideInOperationsList: WordBool dispid 22;
    property NeedsUpdate: WordBool dispid 23;
    procedure ChangeTurret; dispid 24;
    procedure ChangeStation; dispid 25;
    procedure SetAttribute(const Name: WideString; Value: OleVariant); dispid 26;
    procedure DeleteAttribute(const Name: WideString); dispid 27;
    procedure EditRapidApproach(newVal: AcamPostRapidApproach); dispid 28;
    procedure EditRapidRetract(newVal: AcamPostRapidRetract); dispid 29;
    function GetChildOperations: ISubOperations; dispid 30;
    function GetWireData: IWireData; dispid 31;
    procedure SetWireData(const WD: IWireData); dispid 32;
    property PartialGeometries: IPaths readonly dispid 33;
    procedure SaveAsStyle(const FileName: WideString; SaveUserLayer: WordBool); dispid 34;
  end;

// *********************************************************************//
// Interface: IDrawingOptions
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {C445AB60-AB35-11D2-991C-00104B4AF281}
// *********************************************************************//
  IDrawingOptions = interface(IDispatch)
    ['{C445AB60-AB35-11D2-991C-00104B4AF281}']
    function Get_ShowRapids: WordBool; safecall;
    procedure Set_ShowRapids(pVal: WordBool); safecall;
    function Get_ShowTools: WordBool; safecall;
    procedure Set_ShowTools(pVal: WordBool); safecall;
    function Get_ShowMaterialCut: WordBool; safecall;
    procedure Set_ShowMaterialCut(pVal: WordBool); safecall;
    function Get_ShowBothSides: WordBool; safecall;
    procedure Set_ShowBothSides(pVal: WordBool); safecall;
    function Get_ShowGhostTools: WordBool; safecall;
    procedure Set_ShowGhostTools(pVal: WordBool); safecall;
    function Get_ShowBreaks: WordBool; safecall;
    procedure Set_ShowBreaks(pVal: WordBool); safecall;
    function Get_ShowSyncPoints: WordBool; safecall;
    procedure Set_ShowSyncPoints(pVal: WordBool); safecall;
    function Get_DrawToolPathRapidsInWhite: WordBool; safecall;
    procedure Set_DrawToolPathRapidsInWhite(pVal: WordBool); safecall;
    function Get_ShowToolPathArrows: WordBool; safecall;
    procedure Set_ShowToolPathArrows(pVal: WordBool); safecall;
    function Get_ShowToolHolder: WordBool; safecall;
    procedure Set_ShowToolHolder(pVal: WordBool); safecall;
    function Get_ShowGeometryRapids: WordBool; safecall;
    procedure Set_ShowGeometryRapids(pVal: WordBool); safecall;
    function Get_ShowToolPathRapids: WordBool; safecall;
    procedure Set_ShowToolPathRapids(pVal: WordBool); safecall;
    function Get_UseOperationColours: WordBool; safecall;
    procedure Set_UseOperationColours(pVal: WordBool); safecall;
    function Get_ShowRenderFeatureExtractedGeo: WordBool; safecall;
    procedure Set_ShowRenderFeatureExtractedGeo(pVal: WordBool); safecall;
    function Get_ShowRenderGeoWithZLevel: WordBool; safecall;
    procedure Set_ShowRenderGeoWithZLevel(pVal: WordBool); safecall;
    function Get_ShowSurfacesInLayerColour: WordBool; safecall;
    procedure Set_ShowSurfacesInLayerColour(pVal: WordBool); safecall;
    function Get_DrawSolidAsWireFrame: WordBool; safecall;
    procedure Set_DrawSolidAsWireFrame(pVal: WordBool); safecall;
    function Get_DrawMaterialAndFixturesAsSolid: WordBool; safecall;
    procedure Set_DrawMaterialAndFixturesAsSolid(pVal: WordBool); safecall;
    function Get_DrawPartAsSolid: WordBool; safecall;
    procedure Set_DrawPartAsSolid(pVal: WordBool); safecall;
    function Get_ShowUserCode: WordBool; safecall;
    procedure Set_ShowUserCode(pVal: WordBool); safecall;
    function Get_ShowToolAngles: WordBool; safecall;
    procedure Set_ShowToolAngles(pVal: WordBool); safecall;
    function Get_IncludeOriginOnZoomAll: WordBool; safecall;
    procedure Set_IncludeOriginOnZoomAll(pVal: WordBool); safecall;
    function Get_ShowModifiedFeedRates: WordBool; safecall;
    procedure Set_ShowModifiedFeedRates(pVal: WordBool); safecall;
    function Get_ShowUndercuts: WordBool; safecall;
    procedure Set_ShowUndercuts(pVal: WordBool); safecall;
    function Get_ShowFacesInLayerColour: WordBool; safecall;
    procedure Set_ShowFacesInLayerColour(pVal: WordBool); safecall;
    function Get_DrawGeometryNodes: WordBool; safecall;
    procedure Set_DrawGeometryNodes(pVal: WordBool); safecall;
    function Get_DrawElementDirections: WordBool; safecall;
    procedure Set_DrawElementDirections(pVal: WordBool); safecall;
    function Get_ShowLineWidth: WordBool; safecall;
    procedure Set_ShowLineWidth(pVal: WordBool); safecall;
    function Get_DrawToolPathManagedRapidsInWhite: WordBool; safecall;
    procedure Set_DrawToolPathManagedRapidsInWhite(pVal: WordBool); safecall;
    function Get_ShowSupportTags: WordBool; safecall;
    procedure Set_ShowSupportTags(pVal: WordBool); safecall;
    function Get_ShowOpenGeometry: WordBool; safecall;
    procedure Set_ShowOpenGeometry(pVal: WordBool); safecall;
    function Get_DrawSolidEdgesBlack: WordBool; safecall;
    procedure Set_DrawSolidEdgesBlack(pVal: WordBool); safecall;
    function Get_DrawSawHeadPositions: WordBool; safecall;
    procedure Set_DrawSawHeadPositions(pVal: WordBool); safecall;
    property ShowRapids: WordBool read Get_ShowRapids write Set_ShowRapids;
    property ShowTools: WordBool read Get_ShowTools write Set_ShowTools;
    property ShowMaterialCut: WordBool read Get_ShowMaterialCut write Set_ShowMaterialCut;
    property ShowBothSides: WordBool read Get_ShowBothSides write Set_ShowBothSides;
    property ShowGhostTools: WordBool read Get_ShowGhostTools write Set_ShowGhostTools;
    property ShowBreaks: WordBool read Get_ShowBreaks write Set_ShowBreaks;
    property ShowSyncPoints: WordBool read Get_ShowSyncPoints write Set_ShowSyncPoints;
    property DrawToolPathRapidsInWhite: WordBool read Get_DrawToolPathRapidsInWhite write Set_DrawToolPathRapidsInWhite;
    property ShowToolPathArrows: WordBool read Get_ShowToolPathArrows write Set_ShowToolPathArrows;
    property ShowToolHolder: WordBool read Get_ShowToolHolder write Set_ShowToolHolder;
    property ShowGeometryRapids: WordBool read Get_ShowGeometryRapids write Set_ShowGeometryRapids;
    property ShowToolPathRapids: WordBool read Get_ShowToolPathRapids write Set_ShowToolPathRapids;
    property UseOperationColours: WordBool read Get_UseOperationColours write Set_UseOperationColours;
    property ShowRenderFeatureExtractedGeo: WordBool read Get_ShowRenderFeatureExtractedGeo write Set_ShowRenderFeatureExtractedGeo;
    property ShowRenderGeoWithZLevel: WordBool read Get_ShowRenderGeoWithZLevel write Set_ShowRenderGeoWithZLevel;
    property ShowSurfacesInLayerColour: WordBool read Get_ShowSurfacesInLayerColour write Set_ShowSurfacesInLayerColour;
    property DrawSolidAsWireFrame: WordBool read Get_DrawSolidAsWireFrame write Set_DrawSolidAsWireFrame;
    property DrawMaterialAndFixturesAsSolid: WordBool read Get_DrawMaterialAndFixturesAsSolid write Set_DrawMaterialAndFixturesAsSolid;
    property DrawPartAsSolid: WordBool read Get_DrawPartAsSolid write Set_DrawPartAsSolid;
    property ShowUserCode: WordBool read Get_ShowUserCode write Set_ShowUserCode;
    property ShowToolAngles: WordBool read Get_ShowToolAngles write Set_ShowToolAngles;
    property IncludeOriginOnZoomAll: WordBool read Get_IncludeOriginOnZoomAll write Set_IncludeOriginOnZoomAll;
    property ShowModifiedFeedRates: WordBool read Get_ShowModifiedFeedRates write Set_ShowModifiedFeedRates;
    property ShowUndercuts: WordBool read Get_ShowUndercuts write Set_ShowUndercuts;
    property ShowFacesInLayerColour: WordBool read Get_ShowFacesInLayerColour write Set_ShowFacesInLayerColour;
    property DrawGeometryNodes: WordBool read Get_DrawGeometryNodes write Set_DrawGeometryNodes;
    property DrawElementDirections: WordBool read Get_DrawElementDirections write Set_DrawElementDirections;
    property ShowLineWidth: WordBool read Get_ShowLineWidth write Set_ShowLineWidth;
    property DrawToolPathManagedRapidsInWhite: WordBool read Get_DrawToolPathManagedRapidsInWhite write Set_DrawToolPathManagedRapidsInWhite;
    property ShowSupportTags: WordBool read Get_ShowSupportTags write Set_ShowSupportTags;
    property ShowOpenGeometry: WordBool read Get_ShowOpenGeometry write Set_ShowOpenGeometry;
    property DrawSolidEdgesBlack: WordBool read Get_DrawSolidEdgesBlack write Set_DrawSolidEdgesBlack;
    property DrawSawHeadPositions: WordBool read Get_DrawSawHeadPositions write Set_DrawSawHeadPositions;
  end;

// *********************************************************************//
// DispIntf:  IDrawingOptionsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {C445AB60-AB35-11D2-991C-00104B4AF281}
// *********************************************************************//
  IDrawingOptionsDisp = dispinterface
    ['{C445AB60-AB35-11D2-991C-00104B4AF281}']
    property ShowRapids: WordBool dispid 1;
    property ShowTools: WordBool dispid 2;
    property ShowMaterialCut: WordBool dispid 3;
    property ShowBothSides: WordBool dispid 4;
    property ShowGhostTools: WordBool dispid 5;
    property ShowBreaks: WordBool dispid 6;
    property ShowSyncPoints: WordBool dispid 7;
    property DrawToolPathRapidsInWhite: WordBool dispid 8;
    property ShowToolPathArrows: WordBool dispid 9;
    property ShowToolHolder: WordBool dispid 10;
    property ShowGeometryRapids: WordBool dispid 11;
    property ShowToolPathRapids: WordBool dispid 12;
    property UseOperationColours: WordBool dispid 13;
    property ShowRenderFeatureExtractedGeo: WordBool dispid 14;
    property ShowRenderGeoWithZLevel: WordBool dispid 15;
    property ShowSurfacesInLayerColour: WordBool dispid 16;
    property DrawSolidAsWireFrame: WordBool dispid 17;
    property DrawMaterialAndFixturesAsSolid: WordBool dispid 18;
    property DrawPartAsSolid: WordBool dispid 19;
    property ShowUserCode: WordBool dispid 20;
    property ShowToolAngles: WordBool dispid 21;
    property IncludeOriginOnZoomAll: WordBool dispid 22;
    property ShowModifiedFeedRates: WordBool dispid 23;
    property ShowUndercuts: WordBool dispid 24;
    property ShowFacesInLayerColour: WordBool dispid 25;
    property DrawGeometryNodes: WordBool dispid 26;
    property DrawElementDirections: WordBool dispid 27;
    property ShowLineWidth: WordBool dispid 28;
    property DrawToolPathManagedRapidsInWhite: WordBool dispid 29;
    property ShowSupportTags: WordBool dispid 30;
    property ShowOpenGeometry: WordBool dispid 31;
    property DrawSolidEdgesBlack: WordBool dispid 32;
    property DrawSawHeadPositions: WordBool dispid 33;
  end;

// *********************************************************************//
// Interface: IFastGeometry
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {1BCB8440-CF13-11D2-B4BA-00C0DF227F4A}
// *********************************************************************//
  IFastGeometry = interface(IDispatch)
    ['{1BCB8440-CF13-11D2-B4BA-00C0DF227F4A}']
    procedure KnownArc(Radius: Double; CW: WordBool; XCenter: OleVariant; YCenter: OleVariant; 
                       DirIn: OleVariant; DirOut: OleVariant); safecall;
    procedure LineToLineBlend(Radius: Double; XIntersection: OleVariant; YIntersection: OleVariant; 
                              DirIn: OleVariant; DirOut: OleVariant; Length: OleVariant; 
                              Choice: OleVariant); safecall;
    procedure LineToLineChamfer(Dist1: Double; Dist2: Double; XIntersection: OleVariant; 
                                YIntersection: OleVariant; DirIn: OleVariant; DirOut: OleVariant; 
                                Length: OleVariant; Choice: OleVariant); safecall;
    procedure ArcToArc(Radius: Double; CW: WordBool; Over180: WordBool); safecall;
    procedure LineToArc(Radius: Double; CW: WordBool; Over180: WordBool; LineDirection: Double; 
                        XPointOnLine: OleVariant; YPointOnLine: OleVariant); safecall;
    procedure ArcToLine(Radius: Double; CW: WordBool; Over180: WordBool; LineDirection: Double); safecall;
    procedure Point(XIntersection: OleVariant; YIntersection: OleVariant; DirIn: OleVariant; 
                    DirOut: OleVariant; Length: OleVariant; Choice: OleVariant); safecall;
    function CloseAndFinish: IPath; safecall;
    function Finish(EndDirection: OleVariant): IPath; safecall;
  end;

// *********************************************************************//
// DispIntf:  IFastGeometryDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {1BCB8440-CF13-11D2-B4BA-00C0DF227F4A}
// *********************************************************************//
  IFastGeometryDisp = dispinterface
    ['{1BCB8440-CF13-11D2-B4BA-00C0DF227F4A}']
    procedure KnownArc(Radius: Double; CW: WordBool; XCenter: OleVariant; YCenter: OleVariant; 
                       DirIn: OleVariant; DirOut: OleVariant); dispid 1;
    procedure LineToLineBlend(Radius: Double; XIntersection: OleVariant; YIntersection: OleVariant; 
                              DirIn: OleVariant; DirOut: OleVariant; Length: OleVariant; 
                              Choice: OleVariant); dispid 2;
    procedure LineToLineChamfer(Dist1: Double; Dist2: Double; XIntersection: OleVariant; 
                                YIntersection: OleVariant; DirIn: OleVariant; DirOut: OleVariant; 
                                Length: OleVariant; Choice: OleVariant); dispid 3;
    procedure ArcToArc(Radius: Double; CW: WordBool; Over180: WordBool); dispid 4;
    procedure LineToArc(Radius: Double; CW: WordBool; Over180: WordBool; LineDirection: Double; 
                        XPointOnLine: OleVariant; YPointOnLine: OleVariant); dispid 5;
    procedure ArcToLine(Radius: Double; CW: WordBool; Over180: WordBool; LineDirection: Double); dispid 6;
    procedure Point(XIntersection: OleVariant; YIntersection: OleVariant; DirIn: OleVariant; 
                    DirOut: OleVariant; Length: OleVariant; Choice: OleVariant); dispid 7;
    function CloseAndFinish: IPath; dispid 8;
    function Finish(EndDirection: OleVariant): IPath; dispid 9;
  end;

// *********************************************************************//
// Interface: IDimension
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {0691D8C6-4AE8-11D2-9876-00104B4AF281}
// *********************************************************************//
  IDimension = interface(IDispatch)
    ['{0691D8C6-4AE8-11D2-9876-00104B4AF281}']
    function Get_TextHeight: Single; safecall;
    procedure Set_TextHeight(pVal: Single); safecall;
    function Get_ArrowLength: Single; safecall;
    procedure Set_ArrowLength(pVal: Single); safecall;
    function Get_Gap: Single; safecall;
    procedure Set_Gap(pVal: Single); safecall;
    function Get_TextPosition: AcamDimTextPos; safecall;
    procedure Set_TextPosition(pVal: AcamDimTextPos); safecall;
    function Get_TextAlignment: AcamDimTextAlign; safecall;
    procedure Set_TextAlignment(pVal: AcamDimTextAlign); safecall;
    function Get_DecimalPlacesLinear: Smallint; safecall;
    procedure Set_DecimalPlacesLinear(pVal: Smallint); safecall;
    function Get_DecimalPlacesAngle: Smallint; safecall;
    procedure Set_DecimalPlacesAngle(pVal: Smallint); safecall;
    function Get_TrailingZeroes: WordBool; safecall;
    procedure Set_TrailingZeroes(pVal: WordBool); safecall;
    function Get_MarkRadsWithR: WordBool; safecall;
    procedure Set_MarkRadsWithR(pVal: WordBool); safecall;
    function CreateHorizontal(X1: Double; Y1: Double; X2: Double; Y2: Double; XPosition: Double; 
                              YPosition: Double): IPaths; safecall;
    function CreateVertical(X1: Double; Y1: Double; X2: Double; Y2: Double; XPosition: Double; 
                            YPosition: Double): IPaths; safecall;
    function CreateAligned(X1: Double; Y1: Double; X2: Double; Y2: Double; XPosition: Double; 
                           YPosition: Double; XControl: Double; YControl: Double): IPaths; safecall;
    function CreateDiameter(const Element: IElement; XPosition: Double; YPosition: Double; 
                            XControl: Double; YControl: Double): IPaths; safecall;
    function CreateRadius(const Element: IElement; XPosition: Double; YPosition: Double; 
                          XControl: Double; YControl: Double): IPaths; safecall;
    function CreateAlignedArc(const Element: IElement; XPosition: Double; YPosition: Double; 
                              XControl: Double; YControl: Double): IPaths; safecall;
    function CreateAngle(const Element1: IElement; const Element2: IElement; XPosition: Double; 
                         YPosition: Double; XControl: Double; YControl: Double): IPaths; safecall;
    function CreatePoint(X: Double; Y: Double; XPosition: Double; YPosition: Double): IPaths; safecall;
    function CreateMaxXX(const Paths: IPaths; XPosition: Double; YPosition: Double): IPaths; safecall;
    function CreateMaxYY(const Paths: IPaths; XPosition: Double; YPosition: Double; 
                         XControl: Double; YControl: Double): IPaths; safecall;
    procedure Set_Text(const Param1: WideString); safecall;
    function Get_ToleranceFormat: AcamDimTolerance; safecall;
    procedure Set_ToleranceFormat(pVal: AcamDimTolerance); safecall;
    function Get_ToleranceUpper: Single; safecall;
    procedure Set_ToleranceUpper(pVal: Single); safecall;
    function Get_ToleranceLower: Single; safecall;
    procedure Set_ToleranceLower(pVal: Single); safecall;
    procedure SetOrdinateReference(X: Double; Y: Double); safecall;
    function CreateXOrdinate(X: Double; YPickPoint: Double; YPosition: Double): IPaths; safecall;
    function CreateYOrdinate(Y: Double; XPickPoint: Double; XPosition: Double): IPaths; safecall;
    procedure Set_MarkAsCenter1(Param1: WordBool); safecall;
    procedure Set_MarkAsCenter2(Param1: WordBool); safecall;
    function CreateLeaderLine(const Path: IPath): IPaths; safecall;
    function CreateHorizontal2(X1: Double; Y1: Double; X2: Double; Y2: Double; XPosition: Double; 
                               YPosition: Double; XControl: Double; YControl: Double): IPaths; safecall;
    function CreateVertical2(X1: Double; Y1: Double; X2: Double; Y2: Double; XPosition: Double; 
                             YPosition: Double; XControl: Double; YControl: Double): IPaths; safecall;
    procedure UpdateGUISettings; safecall;
    property TextHeight: Single read Get_TextHeight write Set_TextHeight;
    property ArrowLength: Single read Get_ArrowLength write Set_ArrowLength;
    property Gap: Single read Get_Gap write Set_Gap;
    property TextPosition: AcamDimTextPos read Get_TextPosition write Set_TextPosition;
    property TextAlignment: AcamDimTextAlign read Get_TextAlignment write Set_TextAlignment;
    property DecimalPlacesLinear: Smallint read Get_DecimalPlacesLinear write Set_DecimalPlacesLinear;
    property DecimalPlacesAngle: Smallint read Get_DecimalPlacesAngle write Set_DecimalPlacesAngle;
    property TrailingZeroes: WordBool read Get_TrailingZeroes write Set_TrailingZeroes;
    property MarkRadsWithR: WordBool read Get_MarkRadsWithR write Set_MarkRadsWithR;
    property Text: WideString write Set_Text;
    property ToleranceFormat: AcamDimTolerance read Get_ToleranceFormat write Set_ToleranceFormat;
    property ToleranceUpper: Single read Get_ToleranceUpper write Set_ToleranceUpper;
    property ToleranceLower: Single read Get_ToleranceLower write Set_ToleranceLower;
    property MarkAsCenter1: WordBool write Set_MarkAsCenter1;
    property MarkAsCenter2: WordBool write Set_MarkAsCenter2;
  end;

// *********************************************************************//
// DispIntf:  IDimensionDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {0691D8C6-4AE8-11D2-9876-00104B4AF281}
// *********************************************************************//
  IDimensionDisp = dispinterface
    ['{0691D8C6-4AE8-11D2-9876-00104B4AF281}']
    property TextHeight: Single dispid 1;
    property ArrowLength: Single dispid 2;
    property Gap: Single dispid 3;
    property TextPosition: AcamDimTextPos dispid 4;
    property TextAlignment: AcamDimTextAlign dispid 5;
    property DecimalPlacesLinear: Smallint dispid 6;
    property DecimalPlacesAngle: Smallint dispid 7;
    property TrailingZeroes: WordBool dispid 8;
    property MarkRadsWithR: WordBool dispid 9;
    function CreateHorizontal(X1: Double; Y1: Double; X2: Double; Y2: Double; XPosition: Double; 
                              YPosition: Double): IPaths; dispid 10;
    function CreateVertical(X1: Double; Y1: Double; X2: Double; Y2: Double; XPosition: Double; 
                            YPosition: Double): IPaths; dispid 11;
    function CreateAligned(X1: Double; Y1: Double; X2: Double; Y2: Double; XPosition: Double; 
                           YPosition: Double; XControl: Double; YControl: Double): IPaths; dispid 12;
    function CreateDiameter(const Element: IElement; XPosition: Double; YPosition: Double; 
                            XControl: Double; YControl: Double): IPaths; dispid 13;
    function CreateRadius(const Element: IElement; XPosition: Double; YPosition: Double; 
                          XControl: Double; YControl: Double): IPaths; dispid 14;
    function CreateAlignedArc(const Element: IElement; XPosition: Double; YPosition: Double; 
                              XControl: Double; YControl: Double): IPaths; dispid 15;
    function CreateAngle(const Element1: IElement; const Element2: IElement; XPosition: Double; 
                         YPosition: Double; XControl: Double; YControl: Double): IPaths; dispid 16;
    function CreatePoint(X: Double; Y: Double; XPosition: Double; YPosition: Double): IPaths; dispid 17;
    function CreateMaxXX(const Paths: IPaths; XPosition: Double; YPosition: Double): IPaths; dispid 18;
    function CreateMaxYY(const Paths: IPaths; XPosition: Double; YPosition: Double; 
                         XControl: Double; YControl: Double): IPaths; dispid 19;
    property Text: WideString writeonly dispid 20;
    property ToleranceFormat: AcamDimTolerance dispid 21;
    property ToleranceUpper: Single dispid 22;
    property ToleranceLower: Single dispid 23;
    procedure SetOrdinateReference(X: Double; Y: Double); dispid 24;
    function CreateXOrdinate(X: Double; YPickPoint: Double; YPosition: Double): IPaths; dispid 25;
    function CreateYOrdinate(Y: Double; XPickPoint: Double; XPosition: Double): IPaths; dispid 26;
    property MarkAsCenter1: WordBool writeonly dispid 27;
    property MarkAsCenter2: WordBool writeonly dispid 28;
    function CreateLeaderLine(const Path: IPath): IPaths; dispid 29;
    function CreateHorizontal2(X1: Double; Y1: Double; X2: Double; Y2: Double; XPosition: Double; 
                               YPosition: Double; XControl: Double; YControl: Double): IPaths; dispid 30;
    function CreateVertical2(X1: Double; Y1: Double; X2: Double; Y2: Double; XPosition: Double; 
                             YPosition: Double; XControl: Double; YControl: Double): IPaths; dispid 31;
    procedure UpdateGUISettings; dispid 32;
  end;

// *********************************************************************//
// Interface: IViewWindows
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {DD5ECCE1-C0F1-4FEC-A8D3-7D5C899DBE37}
// *********************************************************************//
  IViewWindows = interface(IDispatch)
    ['{DD5ECCE1-C0F1-4FEC-A8D3-7D5C899DBE37}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: Integer): IViewWindow; safecall;
    function Get_Count: Integer; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
  end;

// *********************************************************************//
// DispIntf:  IViewWindowsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {DD5ECCE1-C0F1-4FEC-A8D3-7D5C899DBE37}
// *********************************************************************//
  IViewWindowsDisp = dispinterface
    ['{DD5ECCE1-C0F1-4FEC-A8D3-7D5C899DBE37}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: Integer): IViewWindow; dispid 0;
    property Count: Integer readonly dispid 1;
  end;

// *********************************************************************//
// Interface: IViewWindow
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {491E7F83-8B72-47C8-919C-D07528DB8D4F}
// *********************************************************************//
  IViewWindow = interface(IDispatch)
    ['{491E7F83-8B72-47C8-919C-D07528DB8D4F}']
    function Get_Tmat(i: Smallint): Double; safecall;
    function Get_QuickShading: WordBool; safecall;
    procedure Set_QuickShading(pVal: WordBool); safecall;
    function Get_View: AcamView; safecall;
    procedure Set_View(pVal: AcamView); safecall;
    function Get_ViewPort(i: Smallint): Double; safecall;
    procedure SetViewDirection(X: Double; Y: Double; Z: Double); safecall;
    procedure RotateViewX(Angle: Double); safecall;
    procedure RotateViewY(Angle: Double); safecall;
    procedure RotateViewZ(Angle: Double); safecall;
    procedure Redraw; safecall;
    function Get_ViewWindowHandle: Integer; safecall;
    procedure TranslateView(XPixels: Smallint; YPixels: Smallint); safecall;
    procedure ZoomIn(Fract: Double); safecall;
    procedure ZoomOut(Fract: Double); safecall;
    procedure SetRotationPoint(On_: WordBool; X: Double; Y: Double; Z: Double); safecall;
    function GetRotationPoint(out X: Double; out Y: Double; out Z: Double): WordBool; safecall;
    procedure WorldToPixels(XWorld: Double; YWorld: Double; ZWorld: Double; out XPixel: Double; 
                            out YPixel: Double); safecall;
    procedure PixelsToWorld(XPixel: Double; YPixel: Double; out XWorld: Double; out YWorld: Double; 
                            out ZWorld: Double); safecall;
    procedure HideRotationPoint; safecall;
    function Get_CanRotateView: WordBool; safecall;
    procedure AutoScale; safecall;
    procedure SaveView(out Handle: Integer); safecall;
    procedure RestoreView(Handle: Integer); safecall;
    procedure Close; safecall;
    function Get_RotationMat(i: Smallint): Double; safecall;
    procedure GetPixelsPerMM(out X: Double; out Y: Double); safecall;
    function Get_Scale: Double; safecall;
    property Tmat[i: Smallint]: Double read Get_Tmat;
    property QuickShading: WordBool read Get_QuickShading write Set_QuickShading;
    property View: AcamView read Get_View write Set_View;
    property ViewPort[i: Smallint]: Double read Get_ViewPort;
    property ViewWindowHandle: Integer read Get_ViewWindowHandle;
    property CanRotateView: WordBool read Get_CanRotateView;
    property RotationMat[i: Smallint]: Double read Get_RotationMat;
    property Scale: Double read Get_Scale;
  end;

// *********************************************************************//
// DispIntf:  IViewWindowDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {491E7F83-8B72-47C8-919C-D07528DB8D4F}
// *********************************************************************//
  IViewWindowDisp = dispinterface
    ['{491E7F83-8B72-47C8-919C-D07528DB8D4F}']
    property Tmat[i: Smallint]: Double readonly dispid 1;
    property QuickShading: WordBool dispid 2;
    property View: AcamView dispid 3;
    property ViewPort[i: Smallint]: Double readonly dispid 4;
    procedure SetViewDirection(X: Double; Y: Double; Z: Double); dispid 5;
    procedure RotateViewX(Angle: Double); dispid 6;
    procedure RotateViewY(Angle: Double); dispid 7;
    procedure RotateViewZ(Angle: Double); dispid 8;
    procedure Redraw; dispid 9;
    property ViewWindowHandle: Integer readonly dispid 10;
    procedure TranslateView(XPixels: Smallint; YPixels: Smallint); dispid 11;
    procedure ZoomIn(Fract: Double); dispid 12;
    procedure ZoomOut(Fract: Double); dispid 13;
    procedure SetRotationPoint(On_: WordBool; X: Double; Y: Double; Z: Double); dispid 14;
    function GetRotationPoint(out X: Double; out Y: Double; out Z: Double): WordBool; dispid 15;
    procedure WorldToPixels(XWorld: Double; YWorld: Double; ZWorld: Double; out XPixel: Double; 
                            out YPixel: Double); dispid 16;
    procedure PixelsToWorld(XPixel: Double; YPixel: Double; out XWorld: Double; out YWorld: Double; 
                            out ZWorld: Double); dispid 17;
    procedure HideRotationPoint; dispid 18;
    property CanRotateView: WordBool readonly dispid 19;
    procedure AutoScale; dispid 20;
    procedure SaveView(out Handle: Integer); dispid 21;
    procedure RestoreView(Handle: Integer); dispid 22;
    procedure Close; dispid 23;
    property RotationMat[i: Smallint]: Double readonly dispid 24;
    procedure GetPixelsPerMM(out X: Double; out Y: Double); dispid 25;
    property Scale: Double readonly dispid 26;
  end;

// *********************************************************************//
// Interface: IClamps
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {D785C78E-A86C-4F70-B304-E332A46C25E4}
// *********************************************************************//
  IClamps = interface(IDispatch)
    ['{D785C78E-A86C-4F70-B304-E332A46C25E4}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: OleVariant): IClamp; safecall;
    function Get_Count: Integer; safecall;
    procedure ResetPositions; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
  end;

// *********************************************************************//
// DispIntf:  IClampsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {D785C78E-A86C-4F70-B304-E332A46C25E4}
// *********************************************************************//
  IClampsDisp = dispinterface
    ['{D785C78E-A86C-4F70-B304-E332A46C25E4}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: OleVariant): IClamp; dispid 0;
    property Count: Integer readonly dispid 1;
    procedure ResetPositions; dispid 2;
  end;

// *********************************************************************//
// Interface: IClamp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {61EEB91B-A400-4579-B20E-D2DA9FF865CF}
// *********************************************************************//
  IClamp = interface(IDispatch)
    ['{61EEB91B-A400-4579-B20E-D2DA9FF865CF}']
    function Get_Name: WideString; safecall;
    procedure Set_Name(const pVal: WideString); safecall;
    function Get_GeometryPath: IPath; safecall;
    function Get_Number: Integer; safecall;
    function Get_BasePointX: Double; safecall;
    function Get_BasePointY: Double; safecall;
    function Get_BasePointZ: Double; safecall;
    procedure Move(X: Double; Y: Double; Z: Double; Angle: Double); safecall;
    function Get_GeometrySolidPart: ISolidPart; safecall;
    function Get_Attribute(const Index: WideString): OleVariant; safecall;
    procedure Set_Attribute(const Index: WideString; pVal: OleVariant); safecall;
    function GetAttributeCount: Integer; safecall;
    function GetAttributeName(Index: Integer): WideString; safecall;
    procedure DeleteAttribute(const Index: WideString); safecall;
    function Get_Parent: IClamp; safecall;
    function Get_Layer: ILayer; safecall;
    function Get_MaxX: Double; safecall;
    function Get_MinX: Double; safecall;
    function Get_MaxY: Double; safecall;
    function Get_MinY: Double; safecall;
    function Get_MaxZ: Double; safecall;
    function Get_MinZ: Double; safecall;
    function Get_Visible: WordBool; safecall;
    procedure Set_Visible(pVal: WordBool); safecall;
    procedure Move2(X: OleVariant; Y: OleVariant; Z: OleVariant; Angle: OleVariant); safecall;
    procedure AssignAdditionalGeometry(const Path: IPath); safecall;
    property Name: WideString read Get_Name write Set_Name;
    property GeometryPath: IPath read Get_GeometryPath;
    property Number: Integer read Get_Number;
    property BasePointX: Double read Get_BasePointX;
    property BasePointY: Double read Get_BasePointY;
    property BasePointZ: Double read Get_BasePointZ;
    property GeometrySolidPart: ISolidPart read Get_GeometrySolidPart;
    property Attribute[const Index: WideString]: OleVariant read Get_Attribute write Set_Attribute;
    property Parent: IClamp read Get_Parent;
    property Layer: ILayer read Get_Layer;
    property MaxX: Double read Get_MaxX;
    property MinX: Double read Get_MinX;
    property MaxY: Double read Get_MaxY;
    property MinY: Double read Get_MinY;
    property MaxZ: Double read Get_MaxZ;
    property MinZ: Double read Get_MinZ;
    property Visible: WordBool read Get_Visible write Set_Visible;
  end;

// *********************************************************************//
// DispIntf:  IClampDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {61EEB91B-A400-4579-B20E-D2DA9FF865CF}
// *********************************************************************//
  IClampDisp = dispinterface
    ['{61EEB91B-A400-4579-B20E-D2DA9FF865CF}']
    property Name: WideString dispid 1;
    property GeometryPath: IPath readonly dispid 2;
    property Number: Integer readonly dispid 3;
    property BasePointX: Double readonly dispid 4;
    property BasePointY: Double readonly dispid 5;
    property BasePointZ: Double readonly dispid 6;
    procedure Move(X: Double; Y: Double; Z: Double; Angle: Double); dispid 7;
    property GeometrySolidPart: ISolidPart readonly dispid 8;
    property Attribute[const Index: WideString]: OleVariant dispid 13;
    function GetAttributeCount: Integer; dispid 14;
    function GetAttributeName(Index: Integer): WideString; dispid 15;
    procedure DeleteAttribute(const Index: WideString); dispid 16;
    property Parent: IClamp readonly dispid 17;
    property Layer: ILayer readonly dispid 18;
    property MaxX: Double readonly dispid 25;
    property MinX: Double readonly dispid 26;
    property MaxY: Double readonly dispid 27;
    property MinY: Double readonly dispid 28;
    property MaxZ: Double readonly dispid 29;
    property MinZ: Double readonly dispid 30;
    property Visible: WordBool dispid 31;
    procedure Move2(X: OleVariant; Y: OleVariant; Z: OleVariant; Angle: OleVariant); dispid 32;
    procedure AssignAdditionalGeometry(const Path: IPath); dispid 33;
  end;

// *********************************************************************//
// Interface: IWorkpieces
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {CC1D6143-4939-4004-87F6-15595A568DE7}
// *********************************************************************//
  IWorkpieces = interface(IDispatch)
    ['{CC1D6143-4939-4004-87F6-15595A568DE7}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: Integer): IWorkpiece; safecall;
    function Get_Count: Integer; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
  end;

// *********************************************************************//
// DispIntf:  IWorkpiecesDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {CC1D6143-4939-4004-87F6-15595A568DE7}
// *********************************************************************//
  IWorkpiecesDisp = dispinterface
    ['{CC1D6143-4939-4004-87F6-15595A568DE7}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: Integer): IWorkpiece; dispid 0;
    property Count: Integer readonly dispid 1;
  end;

// *********************************************************************//
// Interface: IWorkpiece
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {B981D40A-6B02-4DE4-967B-E038E9DDC992}
// *********************************************************************//
  IWorkpiece = interface(IDispatch)
    ['{B981D40A-6B02-4DE4-967B-E038E9DDC992}']
    function Get_GeometryPath: IPath; safecall;
    function Get_GeometrySolidPart: ISolidPart; safecall;
    function Get_Attribute(const Index: WideString): OleVariant; safecall;
    procedure Set_Attribute(const Index: WideString; pVal: OleVariant); safecall;
    function GetAttributeCount: Integer; safecall;
    function GetAttributeName(Index: Integer): WideString; safecall;
    procedure DeleteAttribute(const Index: WideString); safecall;
    function Get_MaxX: Double; safecall;
    function Get_MinX: Double; safecall;
    function Get_MaxY: Double; safecall;
    function Get_MinY: Double; safecall;
    function Get_MaxZ: Double; safecall;
    function Get_MinZ: Double; safecall;
    function Get_Visible: WordBool; safecall;
    procedure Set_Visible(pVal: WordBool); safecall;
    function Get_ColorRGB: OLE_COLOR; safecall;
    function Get_GeometrySolidPartFromRZPath(Tolerance: Double): ISolidPart; safecall;
    function Get_MoveFeedRate: Double; safecall;
    procedure Set_MoveFeedRate(pVal: Double); safecall;
    procedure GetReferencePoint(out X: Double; out Y: Double; out Z: Double); safecall;
    procedure SetReferencePoint(X: Double; Y: Double; Z: Double); safecall;
    property GeometryPath: IPath read Get_GeometryPath;
    property GeometrySolidPart: ISolidPart read Get_GeometrySolidPart;
    property Attribute[const Index: WideString]: OleVariant read Get_Attribute write Set_Attribute;
    property MaxX: Double read Get_MaxX;
    property MinX: Double read Get_MinX;
    property MaxY: Double read Get_MaxY;
    property MinY: Double read Get_MinY;
    property MaxZ: Double read Get_MaxZ;
    property MinZ: Double read Get_MinZ;
    property Visible: WordBool read Get_Visible write Set_Visible;
    property ColorRGB: OLE_COLOR read Get_ColorRGB;
    property GeometrySolidPartFromRZPath[Tolerance: Double]: ISolidPart read Get_GeometrySolidPartFromRZPath;
    property MoveFeedRate: Double read Get_MoveFeedRate write Set_MoveFeedRate;
  end;

// *********************************************************************//
// DispIntf:  IWorkpieceDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {B981D40A-6B02-4DE4-967B-E038E9DDC992}
// *********************************************************************//
  IWorkpieceDisp = dispinterface
    ['{B981D40A-6B02-4DE4-967B-E038E9DDC992}']
    property GeometryPath: IPath readonly dispid 2;
    property GeometrySolidPart: ISolidPart readonly dispid 8;
    property Attribute[const Index: WideString]: OleVariant dispid 13;
    function GetAttributeCount: Integer; dispid 14;
    function GetAttributeName(Index: Integer): WideString; dispid 15;
    procedure DeleteAttribute(const Index: WideString); dispid 16;
    property MaxX: Double readonly dispid 25;
    property MinX: Double readonly dispid 26;
    property MaxY: Double readonly dispid 27;
    property MinY: Double readonly dispid 28;
    property MaxZ: Double readonly dispid 29;
    property MinZ: Double readonly dispid 30;
    property Visible: WordBool dispid 31;
    property ColorRGB: OLE_COLOR readonly dispid 32;
    property GeometrySolidPartFromRZPath[Tolerance: Double]: ISolidPart readonly dispid 33;
    property MoveFeedRate: Double dispid 34;
    procedure GetReferencePoint(out X: Double; out Y: Double; out Z: Double); dispid 35;
    procedure SetReferencePoint(X: Double; Y: Double; Z: Double); dispid 36;
  end;

// *********************************************************************//
// Interface: IMachineConfiguration
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {DED8D23F-2F81-4E8F-8C87-2567B7747552}
// *********************************************************************//
  IMachineConfiguration = interface(IDispatch)
    ['{DED8D23F-2F81-4E8F-8C87-2567B7747552}']
    function Get_MoveX: AcamMCMoveType; safecall;
    procedure Set_MoveX(pVal: AcamMCMoveType); safecall;
    function Get_MoveY: AcamMCMoveType; safecall;
    procedure Set_MoveY(pVal: AcamMCMoveType); safecall;
    function Get_MoveZ: AcamMCMoveType; safecall;
    procedure Set_MoveZ(pVal: AcamMCMoveType); safecall;
    function Get_RotateX: AcamMCRotateType; safecall;
    procedure Set_RotateX(pVal: AcamMCRotateType); safecall;
    function Get_RotateY: AcamMCRotateType; safecall;
    procedure Set_RotateY(pVal: AcamMCRotateType); safecall;
    function Get_RotateZ: AcamMCRotateType; safecall;
    procedure Set_RotateZ(pVal: AcamMCRotateType); safecall;
    function Get_CWTilt: WordBool; safecall;
    procedure Set_CWTilt(pVal: WordBool); safecall;
    function Get_RotateBothAtSameTime: WordBool; safecall;
    procedure Set_RotateBothAtSameTime(pVal: WordBool); safecall;
    function Get_ToolHomeSet: WordBool; safecall;
    procedure Set_ToolHomeSet(pVal: WordBool); safecall;
    function Get_ToolHomeX: Double; safecall;
    procedure Set_ToolHomeX(pVal: Double); safecall;
    function Get_ToolHomeY: Double; safecall;
    procedure Set_ToolHomeY(pVal: Double); safecall;
    function Get_ToolHomeZ: Double; safecall;
    procedure Set_ToolHomeZ(pVal: Double); safecall;
    function Get_XAxisY: Double; safecall;
    procedure Set_XAxisY(pVal: Double); safecall;
    function Get_XAxisZ: Double; safecall;
    procedure Set_XAxisZ(pVal: Double); safecall;
    function Get_YAxisZ: Double; safecall;
    procedure Set_YAxisZ(pVal: Double); safecall;
    function Get_YAxisX: Double; safecall;
    procedure Set_YAxisX(pVal: Double); safecall;
    function Get_ZAxisX: Double; safecall;
    procedure Set_ZAxisX(pVal: Double); safecall;
    function Get_ZAxisY: Double; safecall;
    procedure Set_ZAxisY(pVal: Double); safecall;
    function Get_CardanicAxisPoint1X: Double; safecall;
    function Get_CardanicAxisPoint1Y: Double; safecall;
    function Get_CardanicAxisPoint1Z: Double; safecall;
    function Get_CardanicAxisPoint2X: Double; safecall;
    function Get_CardanicAxisPoint2Y: Double; safecall;
    function Get_CardanicAxisPoint2Z: Double; safecall;
    function Get_IsCardanic: WordBool; safecall;
    procedure Set_IsCardanic(pVal: WordBool); safecall;
    function Get_CardanicAngle: Double; safecall;
    procedure SetCardanicAxis(X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; Z2: Double); safecall;
    procedure AddSlaveHeadPosition(X: Double; Y: Double; Z: Double); safecall;
    procedure ClearSlaveHeadPositions; safecall;
    function Get_XAxisSet: WordBool; safecall;
    function Get_YAxisSet: WordBool; safecall;
    function Get_ZAxisSet: WordBool; safecall;
    function Get_DrillUnitHomeSet: WordBool; safecall;
    procedure Set_DrillUnitHomeSet(pVal: WordBool); safecall;
    function Get_DrillUnitHomeX: Double; safecall;
    procedure Set_DrillUnitHomeX(pVal: Double); safecall;
    function Get_DrillUnitHomeY: Double; safecall;
    procedure Set_DrillUnitHomeY(pVal: Double); safecall;
    function Get_DrillUnitHomeZ: Double; safecall;
    procedure Set_DrillUnitHomeZ(pVal: Double); safecall;
    function GetPrimaryAxis: AcamMCAxis; safecall;
    procedure GetSlaveHeadPosition(Index: Integer; out pX: Double; out pY: Double; out pZ: Double); safecall;
    function Get_SlaveHeadPositionCount: Integer; safecall;
    property MoveX: AcamMCMoveType read Get_MoveX write Set_MoveX;
    property MoveY: AcamMCMoveType read Get_MoveY write Set_MoveY;
    property MoveZ: AcamMCMoveType read Get_MoveZ write Set_MoveZ;
    property RotateX: AcamMCRotateType read Get_RotateX write Set_RotateX;
    property RotateY: AcamMCRotateType read Get_RotateY write Set_RotateY;
    property RotateZ: AcamMCRotateType read Get_RotateZ write Set_RotateZ;
    property CWTilt: WordBool read Get_CWTilt write Set_CWTilt;
    property RotateBothAtSameTime: WordBool read Get_RotateBothAtSameTime write Set_RotateBothAtSameTime;
    property ToolHomeSet: WordBool read Get_ToolHomeSet write Set_ToolHomeSet;
    property ToolHomeX: Double read Get_ToolHomeX write Set_ToolHomeX;
    property ToolHomeY: Double read Get_ToolHomeY write Set_ToolHomeY;
    property ToolHomeZ: Double read Get_ToolHomeZ write Set_ToolHomeZ;
    property XAxisY: Double read Get_XAxisY write Set_XAxisY;
    property XAxisZ: Double read Get_XAxisZ write Set_XAxisZ;
    property YAxisZ: Double read Get_YAxisZ write Set_YAxisZ;
    property YAxisX: Double read Get_YAxisX write Set_YAxisX;
    property ZAxisX: Double read Get_ZAxisX write Set_ZAxisX;
    property ZAxisY: Double read Get_ZAxisY write Set_ZAxisY;
    property CardanicAxisPoint1X: Double read Get_CardanicAxisPoint1X;
    property CardanicAxisPoint1Y: Double read Get_CardanicAxisPoint1Y;
    property CardanicAxisPoint1Z: Double read Get_CardanicAxisPoint1Z;
    property CardanicAxisPoint2X: Double read Get_CardanicAxisPoint2X;
    property CardanicAxisPoint2Y: Double read Get_CardanicAxisPoint2Y;
    property CardanicAxisPoint2Z: Double read Get_CardanicAxisPoint2Z;
    property IsCardanic: WordBool read Get_IsCardanic write Set_IsCardanic;
    property CardanicAngle: Double read Get_CardanicAngle;
    property XAxisSet: WordBool read Get_XAxisSet;
    property YAxisSet: WordBool read Get_YAxisSet;
    property ZAxisSet: WordBool read Get_ZAxisSet;
    property DrillUnitHomeSet: WordBool read Get_DrillUnitHomeSet write Set_DrillUnitHomeSet;
    property DrillUnitHomeX: Double read Get_DrillUnitHomeX write Set_DrillUnitHomeX;
    property DrillUnitHomeY: Double read Get_DrillUnitHomeY write Set_DrillUnitHomeY;
    property DrillUnitHomeZ: Double read Get_DrillUnitHomeZ write Set_DrillUnitHomeZ;
    property SlaveHeadPositionCount: Integer read Get_SlaveHeadPositionCount;
  end;

// *********************************************************************//
// DispIntf:  IMachineConfigurationDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {DED8D23F-2F81-4E8F-8C87-2567B7747552}
// *********************************************************************//
  IMachineConfigurationDisp = dispinterface
    ['{DED8D23F-2F81-4E8F-8C87-2567B7747552}']
    property MoveX: AcamMCMoveType dispid 1;
    property MoveY: AcamMCMoveType dispid 2;
    property MoveZ: AcamMCMoveType dispid 3;
    property RotateX: AcamMCRotateType dispid 4;
    property RotateY: AcamMCRotateType dispid 5;
    property RotateZ: AcamMCRotateType dispid 6;
    property CWTilt: WordBool dispid 7;
    property RotateBothAtSameTime: WordBool dispid 8;
    property ToolHomeSet: WordBool dispid 9;
    property ToolHomeX: Double dispid 10;
    property ToolHomeY: Double dispid 11;
    property ToolHomeZ: Double dispid 12;
    property XAxisY: Double dispid 13;
    property XAxisZ: Double dispid 14;
    property YAxisZ: Double dispid 15;
    property YAxisX: Double dispid 16;
    property ZAxisX: Double dispid 17;
    property ZAxisY: Double dispid 18;
    property CardanicAxisPoint1X: Double readonly dispid 19;
    property CardanicAxisPoint1Y: Double readonly dispid 20;
    property CardanicAxisPoint1Z: Double readonly dispid 21;
    property CardanicAxisPoint2X: Double readonly dispid 22;
    property CardanicAxisPoint2Y: Double readonly dispid 23;
    property CardanicAxisPoint2Z: Double readonly dispid 24;
    property IsCardanic: WordBool dispid 25;
    property CardanicAngle: Double readonly dispid 26;
    procedure SetCardanicAxis(X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; Z2: Double); dispid 27;
    procedure AddSlaveHeadPosition(X: Double; Y: Double; Z: Double); dispid 28;
    procedure ClearSlaveHeadPositions; dispid 29;
    property XAxisSet: WordBool readonly dispid 30;
    property YAxisSet: WordBool readonly dispid 31;
    property ZAxisSet: WordBool readonly dispid 32;
    property DrillUnitHomeSet: WordBool dispid 33;
    property DrillUnitHomeX: Double dispid 34;
    property DrillUnitHomeY: Double dispid 35;
    property DrillUnitHomeZ: Double dispid 36;
    function GetPrimaryAxis: AcamMCAxis; dispid 37;
    procedure GetSlaveHeadPosition(Index: Integer; out pX: Double; out pY: Double; out pZ: Double); dispid 38;
    property SlaveHeadPositionCount: Integer readonly dispid 39;
  end;

// *********************************************************************//
// Interface: IMachineComponents
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {BC65161F-F3B7-4558-ACA3-33C561ED9D8A}
// *********************************************************************//
  IMachineComponents = interface(IDispatch)
    ['{BC65161F-F3B7-4558-ACA3-33C561ED9D8A}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: Integer): IMachineComponent; safecall;
    function Get_Count: Integer; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
  end;

// *********************************************************************//
// DispIntf:  IMachineComponentsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {BC65161F-F3B7-4558-ACA3-33C561ED9D8A}
// *********************************************************************//
  IMachineComponentsDisp = dispinterface
    ['{BC65161F-F3B7-4558-ACA3-33C561ED9D8A}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: Integer): IMachineComponent; dispid 0;
    property Count: Integer readonly dispid 1;
  end;

// *********************************************************************//
// Interface: IMachineComponent
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {2943E4E6-6AD8-470D-88FD-58EC735C529F}
// *********************************************************************//
  IMachineComponent = interface(IDispatch)
    ['{2943E4E6-6AD8-470D-88FD-58EC735C529F}']
    function Get_GeometryPath: IPath; safecall;
    function Get_GeometrySolidPart: ISolidPart; safecall;
    function Get_Attribute(const Index: WideString): OleVariant; safecall;
    procedure Set_Attribute(const Index: WideString; pVal: OleVariant); safecall;
    function GetAttributeCount: Integer; safecall;
    function GetAttributeName(Index: Integer): WideString; safecall;
    procedure DeleteAttribute(const Index: WideString); safecall;
    function Get_MaxX: Double; safecall;
    function Get_MinX: Double; safecall;
    function Get_MaxY: Double; safecall;
    function Get_MinY: Double; safecall;
    function Get_MaxZ: Double; safecall;
    function Get_MinZ: Double; safecall;
    function Get_Visible: WordBool; safecall;
    procedure Set_Visible(pVal: WordBool); safecall;
    function Get_ColorRGB: OLE_COLOR; safecall;
    function Get_type_: AcamMachineComponentType; safecall;
    procedure Set_type_(pVal: AcamMachineComponentType); safecall;
    function Get_CanMoveX: WordBool; safecall;
    procedure Set_CanMoveX(pVal: WordBool); safecall;
    function Get_CanMoveY: WordBool; safecall;
    procedure Set_CanMoveY(pVal: WordBool); safecall;
    function Get_CanMoveZ: WordBool; safecall;
    procedure Set_CanMoveZ(pVal: WordBool); safecall;
    function Get_CanRotateX: WordBool; safecall;
    procedure Set_CanRotateX(pVal: WordBool); safecall;
    function Get_CanRotateY: WordBool; safecall;
    procedure Set_CanRotateY(pVal: WordBool); safecall;
    function Get_CanRotateZ: WordBool; safecall;
    procedure Set_CanRotateZ(pVal: WordBool); safecall;
    function Get_Name: WideString; safecall;
    procedure Set_Name(const pVal: WideString); safecall;
    property GeometryPath: IPath read Get_GeometryPath;
    property GeometrySolidPart: ISolidPart read Get_GeometrySolidPart;
    property Attribute[const Index: WideString]: OleVariant read Get_Attribute write Set_Attribute;
    property MaxX: Double read Get_MaxX;
    property MinX: Double read Get_MinX;
    property MaxY: Double read Get_MaxY;
    property MinY: Double read Get_MinY;
    property MaxZ: Double read Get_MaxZ;
    property MinZ: Double read Get_MinZ;
    property Visible: WordBool read Get_Visible write Set_Visible;
    property ColorRGB: OLE_COLOR read Get_ColorRGB;
    property type_: AcamMachineComponentType read Get_type_ write Set_type_;
    property CanMoveX: WordBool read Get_CanMoveX write Set_CanMoveX;
    property CanMoveY: WordBool read Get_CanMoveY write Set_CanMoveY;
    property CanMoveZ: WordBool read Get_CanMoveZ write Set_CanMoveZ;
    property CanRotateX: WordBool read Get_CanRotateX write Set_CanRotateX;
    property CanRotateY: WordBool read Get_CanRotateY write Set_CanRotateY;
    property CanRotateZ: WordBool read Get_CanRotateZ write Set_CanRotateZ;
    property Name: WideString read Get_Name write Set_Name;
  end;

// *********************************************************************//
// DispIntf:  IMachineComponentDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {2943E4E6-6AD8-470D-88FD-58EC735C529F}
// *********************************************************************//
  IMachineComponentDisp = dispinterface
    ['{2943E4E6-6AD8-470D-88FD-58EC735C529F}']
    property GeometryPath: IPath readonly dispid 2;
    property GeometrySolidPart: ISolidPart readonly dispid 8;
    property Attribute[const Index: WideString]: OleVariant dispid 13;
    function GetAttributeCount: Integer; dispid 14;
    function GetAttributeName(Index: Integer): WideString; dispid 15;
    procedure DeleteAttribute(const Index: WideString); dispid 16;
    property MaxX: Double readonly dispid 25;
    property MinX: Double readonly dispid 26;
    property MaxY: Double readonly dispid 27;
    property MinY: Double readonly dispid 28;
    property MaxZ: Double readonly dispid 29;
    property MinZ: Double readonly dispid 30;
    property Visible: WordBool dispid 31;
    property ColorRGB: OLE_COLOR readonly dispid 32;
    property type_: AcamMachineComponentType dispid 33;
    property CanMoveX: WordBool dispid 34;
    property CanMoveY: WordBool dispid 35;
    property CanMoveZ: WordBool dispid 36;
    property CanRotateX: WordBool dispid 37;
    property CanRotateY: WordBool dispid 38;
    property CanRotateZ: WordBool dispid 39;
    property Name: WideString dispid 40;
  end;

// *********************************************************************//
// Interface: ISnapData
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {FB81ED10-4117-45A7-97B8-D27D87D39422}
// *********************************************************************//
  ISnapData = interface(IDispatch)
    ['{FB81ED10-4117-45A7-97B8-D27D87D39422}']
    function Get_SnapMode: AcamSnap; safecall;
    function Get_Element: IElement; safecall;
    function Get_Path: IPath; safecall;
    function Get_XLocal: Double; safecall;
    function Get_YLocal: Double; safecall;
    function Get_XGlobal: Double; safecall;
    function Get_YGlobal: Double; safecall;
    function Get_ZGlobal: Double; safecall;
    property SnapMode: AcamSnap read Get_SnapMode;
    property Element: IElement read Get_Element;
    property Path: IPath read Get_Path;
    property XLocal: Double read Get_XLocal;
    property YLocal: Double read Get_YLocal;
    property XGlobal: Double read Get_XGlobal;
    property YGlobal: Double read Get_YGlobal;
    property ZGlobal: Double read Get_ZGlobal;
  end;

// *********************************************************************//
// DispIntf:  ISnapDataDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {FB81ED10-4117-45A7-97B8-D27D87D39422}
// *********************************************************************//
  ISnapDataDisp = dispinterface
    ['{FB81ED10-4117-45A7-97B8-D27D87D39422}']
    property SnapMode: AcamSnap readonly dispid 1;
    property Element: IElement readonly dispid 2;
    property Path: IPath readonly dispid 3;
    property XLocal: Double readonly dispid 4;
    property YLocal: Double readonly dispid 5;
    property XGlobal: Double readonly dispid 6;
    property YGlobal: Double readonly dispid 7;
    property ZGlobal: Double readonly dispid 8;
  end;

// *********************************************************************//
// Interface: ILatheMachineConfiguration
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {4F21326B-FC0F-4F68-804E-46EFE2B0ABC8}
// *********************************************************************//
  ILatheMachineConfiguration = interface(IDispatch)
    ['{4F21326B-FC0F-4F68-804E-46EFE2B0ABC8}']
    function Get_MainSpindleMoveZ: AcamMCMoveType; safecall;
    procedure Set_MainSpindleMoveZ(pVal: AcamMCMoveType); safecall;
    function Get_SubSpindleMoveZ: AcamMCMoveType; safecall;
    procedure Set_SubSpindleMoveZ(pVal: AcamMCMoveType); safecall;
    property MainSpindleMoveZ: AcamMCMoveType read Get_MainSpindleMoveZ write Set_MainSpindleMoveZ;
    property SubSpindleMoveZ: AcamMCMoveType read Get_SubSpindleMoveZ write Set_SubSpindleMoveZ;
  end;

// *********************************************************************//
// DispIntf:  ILatheMachineConfigurationDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {4F21326B-FC0F-4F68-804E-46EFE2B0ABC8}
// *********************************************************************//
  ILatheMachineConfigurationDisp = dispinterface
    ['{4F21326B-FC0F-4F68-804E-46EFE2B0ABC8}']
    property MainSpindleMoveZ: AcamMCMoveType dispid 1;
    property SubSpindleMoveZ: AcamMCMoveType dispid 2;
  end;

// *********************************************************************//
// Interface: IR2V
// Flags:     (4560) Hidden Dual NonExtensible OleAutomation Dispatchable
// GUID:      {E4168E30-1627-4076-BADE-06B5713B3FF3}
// *********************************************************************//
  IR2V = interface(IDispatch)
    ['{E4168E30-1627-4076-BADE-06B5713B3FF3}']
    function OpenRaster(const fname: WideString; out pPixelperMeter: Integer): Integer; safecall;
    procedure DelObject(hBmp: Integer); safecall;
    function SaveRaster(const fname: WideString; hBmp: Integer; pixelPerMeter: Integer): Integer; safecall;
    function RotateByLine(hBmp: Integer; pixelPerMeter: Integer; xBeg: Integer; yBeg: Integer; 
                          xEnd: Integer; yEnd: Integer): Integer; safecall;
    function MirrorVertically(hBmp: Integer): Integer; safecall;
    function RotateLeft(hBmp: Integer; pixelPerMeter: Integer): Integer; safecall;
    function RotateRight(hBmp: Integer; pixelPerMeter: Integer): Integer; safecall;
    function Negate(hBmp: Integer): Integer; safecall;
    function Crop(hBmp: Integer; pixelPerMeter: Integer; xTopLeft: Integer; yTopLeft: Integer; 
                  xBottomRight: Integer; yBottomRight: Integer): Integer; safecall;
    function FillSmallHoles(hBmp: Integer): Integer; safecall;
    function FillHoles(hBmp: Integer): Integer; safecall;
    function Connect(hBmp: Integer): Integer; safecall;
    function Clean(hBmp: Integer): Integer; safecall;
    function Thin(hBmp: Integer): Integer; safecall;
    function Thicken(hBmp: Integer): Integer; safecall;
    function Vectorize(hBmp: Integer; pixelPerMeter: Integer; const parameters: WideString; 
                       progrCallback: Integer): Integer; safecall;
    function VectorizeWithoutDXF(hBmp: Integer; pixelPerMeter: Integer; 
                                 const parameters: WideString; progrCallback: Integer): Integer; safecall;
    function GetDObjType: Integer; safecall;
    function FreeMemDobjs: Integer; safecall;
    function GetLine(out pbegx: Double; out pbegy: Double; out pendx: Double; out pendy: Double): Integer; safecall;
    function MoveNextDObj: Integer; safecall;
    function MoveFirstDObj: Integer; safecall;
    function GetPLinePointsCount: Integer; safecall;
    function GetPLinePoint(Number: Integer; out pvalx: Double; out pvaly: Double): Integer; safecall;
    function GetArc(out pcenterx: Double; out pcentery: Double; out pradius: Double; 
                    out pstartangle: Double; out pendangle: Double): Integer; safecall;
    procedure Stop; safecall;
    function IsVectorizationTerminated: Integer; safecall;
    function Request: Integer; safecall;
    procedure Reply(Reply: Integer); safecall;
    procedure ClearSettings; safecall;
    procedure AddSettingLine(const Line: WideString); safecall;
    function VectorizeGS(hBmp: Integer; pixelPerMeter: Integer; progrCallback: Integer): Integer; safecall;
    function GetProgress: Integer; safecall;
    function IsCurOperChanged: Integer; safecall;
    function GetCuOper: WideString; safecall;
    procedure SetScCallBack(Val: Integer); safecall;
  end;

// *********************************************************************//
// DispIntf:  IR2VDisp
// Flags:     (4560) Hidden Dual NonExtensible OleAutomation Dispatchable
// GUID:      {E4168E30-1627-4076-BADE-06B5713B3FF3}
// *********************************************************************//
  IR2VDisp = dispinterface
    ['{E4168E30-1627-4076-BADE-06B5713B3FF3}']
    function OpenRaster(const fname: WideString; out pPixelperMeter: Integer): Integer; dispid 1610743808;
    procedure DelObject(hBmp: Integer); dispid 1610743809;
    function SaveRaster(const fname: WideString; hBmp: Integer; pixelPerMeter: Integer): Integer; dispid 1610743810;
    function RotateByLine(hBmp: Integer; pixelPerMeter: Integer; xBeg: Integer; yBeg: Integer; 
                          xEnd: Integer; yEnd: Integer): Integer; dispid 1610743811;
    function MirrorVertically(hBmp: Integer): Integer; dispid 1610743812;
    function RotateLeft(hBmp: Integer; pixelPerMeter: Integer): Integer; dispid 1610743813;
    function RotateRight(hBmp: Integer; pixelPerMeter: Integer): Integer; dispid 1610743814;
    function Negate(hBmp: Integer): Integer; dispid 1610743815;
    function Crop(hBmp: Integer; pixelPerMeter: Integer; xTopLeft: Integer; yTopLeft: Integer; 
                  xBottomRight: Integer; yBottomRight: Integer): Integer; dispid 1610743816;
    function FillSmallHoles(hBmp: Integer): Integer; dispid 1610743817;
    function FillHoles(hBmp: Integer): Integer; dispid 1610743818;
    function Connect(hBmp: Integer): Integer; dispid 1610743819;
    function Clean(hBmp: Integer): Integer; dispid 1610743820;
    function Thin(hBmp: Integer): Integer; dispid 1610743821;
    function Thicken(hBmp: Integer): Integer; dispid 1610743822;
    function Vectorize(hBmp: Integer; pixelPerMeter: Integer; const parameters: WideString; 
                       progrCallback: Integer): Integer; dispid 1610743823;
    function VectorizeWithoutDXF(hBmp: Integer; pixelPerMeter: Integer; 
                                 const parameters: WideString; progrCallback: Integer): Integer; dispid 1610743824;
    function GetDObjType: Integer; dispid 1610743825;
    function FreeMemDobjs: Integer; dispid 1610743826;
    function GetLine(out pbegx: Double; out pbegy: Double; out pendx: Double; out pendy: Double): Integer; dispid 1610743827;
    function MoveNextDObj: Integer; dispid 1610743828;
    function MoveFirstDObj: Integer; dispid 1610743829;
    function GetPLinePointsCount: Integer; dispid 1610743830;
    function GetPLinePoint(Number: Integer; out pvalx: Double; out pvaly: Double): Integer; dispid 1610743831;
    function GetArc(out pcenterx: Double; out pcentery: Double; out pradius: Double; 
                    out pstartangle: Double; out pendangle: Double): Integer; dispid 1610743832;
    procedure Stop; dispid 1610743833;
    function IsVectorizationTerminated: Integer; dispid 1610743834;
    function Request: Integer; dispid 1610743835;
    procedure Reply(Reply: Integer); dispid 1610743836;
    procedure ClearSettings; dispid 1610743837;
    procedure AddSettingLine(const Line: WideString); dispid 1610743838;
    function VectorizeGS(hBmp: Integer; pixelPerMeter: Integer; progrCallback: Integer): Integer; dispid 1610743839;
    function GetProgress: Integer; dispid 1610743840;
    function IsCurOperChanged: Integer; dispid 1610743841;
    function GetCuOper: WideString; dispid 1610743842;
    procedure SetScCallBack(Val: Integer); dispid 1610743843;
  end;

// *********************************************************************//
// Interface: IShadedBall
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {6E6C9DF3-67AB-404D-AC7C-048ED8FD86BC}
// *********************************************************************//
  IShadedBall = interface(IDispatch)
    ['{6E6C9DF3-67AB-404D-AC7C-048ED8FD86BC}']
    procedure Add(X: Double; Y: Double; Z: Double); safecall;
    procedure Remove(X: Double; Y: Double; Z: Double); safecall;
    procedure Clear; safecall;
  end;

// *********************************************************************//
// DispIntf:  IShadedBallDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {6E6C9DF3-67AB-404D-AC7C-048ED8FD86BC}
// *********************************************************************//
  IShadedBallDisp = dispinterface
    ['{6E6C9DF3-67AB-404D-AC7C-048ED8FD86BC}']
    procedure Add(X: Double; Y: Double; Z: Double); dispid 1;
    procedure Remove(X: Double; Y: Double; Z: Double); dispid 2;
    procedure Clear; dispid 3;
  end;

// *********************************************************************//
// Interface: IToolTurrets
// Flags:     (5056) Dual NonExtensible OleAutomation Restricted Dispatchable
// GUID:      {B9B332B7-3D60-41ED-A8ED-36E6DE3BBC7F}
// *********************************************************************//
  IToolTurrets = interface(IDispatch)
    ['{B9B332B7-3D60-41ED-A8ED-36E6DE3BBC7F}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: Integer): IToolTurret; safecall;
    function Get_Count: Integer; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
  end;

// *********************************************************************//
// DispIntf:  IToolTurretsDisp
// Flags:     (5056) Dual NonExtensible OleAutomation Restricted Dispatchable
// GUID:      {B9B332B7-3D60-41ED-A8ED-36E6DE3BBC7F}
// *********************************************************************//
  IToolTurretsDisp = dispinterface
    ['{B9B332B7-3D60-41ED-A8ED-36E6DE3BBC7F}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: Integer): IToolTurret; dispid 0;
    property Count: Integer readonly dispid 1;
  end;

// *********************************************************************//
// Interface: IPathsBuilder
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {6C9958D6-E9D7-4A7D-8F19-815DE56426E0}
// *********************************************************************//
  IPathsBuilder = interface(IDispatch)
    ['{6C9958D6-E9D7-4A7D-8F19-815DE56426E0}']
    function Create2DLine(X1: Double; Y1: Double; X2: Double; Y2: Double): IPath; safecall;
    procedure Finish; safecall;
    procedure JoinGeosQuick(Tolerance: Double); safecall;
    function SplineToPath(const Spline: ISpline; Tolerance: Double): IPath; safecall;
    procedure Delete; safecall;
    function CreateCircle(Diameter: Double; CenterX: Double; CenterY: Double): IPath; safecall;
    procedure MoveToPathsBuilder(const OtherBuilder: IPathsBuilder); safecall;
    function Create3DPolyline(X: Double; Y: Double; Z: Double): IPolyLine; safecall;
    function Create2DGeometry(X: Double; Y: Double): IGeo2D; safecall;
    function CreateCircle2(Diameter: Double; CenterX: Double; CenterY: Double; CW: WordBool; 
                           StartDir: Double): IPath; safecall;
    function CreateRectangle(X1: Double; Y1: Double; X2: Double; Y2: Double): IPath; safecall;
    function CreateCadGeometry: IGeoCad; safecall;
    procedure Clip(const pVal: IPath); safecall;
  end;

// *********************************************************************//
// DispIntf:  IPathsBuilderDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {6C9958D6-E9D7-4A7D-8F19-815DE56426E0}
// *********************************************************************//
  IPathsBuilderDisp = dispinterface
    ['{6C9958D6-E9D7-4A7D-8F19-815DE56426E0}']
    function Create2DLine(X1: Double; Y1: Double; X2: Double; Y2: Double): IPath; dispid 1;
    procedure Finish; dispid 2;
    procedure JoinGeosQuick(Tolerance: Double); dispid 3;
    function SplineToPath(const Spline: ISpline; Tolerance: Double): IPath; dispid 4;
    procedure Delete; dispid 5;
    function CreateCircle(Diameter: Double; CenterX: Double; CenterY: Double): IPath; dispid 6;
    procedure MoveToPathsBuilder(const OtherBuilder: IPathsBuilder); dispid 7;
    function Create3DPolyline(X: Double; Y: Double; Z: Double): IPolyLine; dispid 8;
    function Create2DGeometry(X: Double; Y: Double): IGeo2D; dispid 9;
    function CreateCircle2(Diameter: Double; CenterX: Double; CenterY: Double; CW: WordBool; 
                           StartDir: Double): IPath; dispid 10;
    function CreateRectangle(X1: Double; Y1: Double; X2: Double; Y2: Double): IPath; dispid 11;
    function CreateCadGeometry: IGeoCad; dispid 12;
    procedure Clip(const pVal: IPath); dispid 13;
  end;

// *********************************************************************//
// Interface: ICadInputSettings
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {CBA3E9D2-4A22-11D2-9874-00104B4AF281}
// *********************************************************************//
  ICadInputSettings = interface(IDispatch)
    ['{CBA3E9D2-4A22-11D2-9874-00104B4AF281}']
    function Get_BreakTol: Double; safecall;
    procedure Set_BreakTol(pVal: Double); safecall;
    function Get_CombineTangentialElements: WordBool; safecall;
    procedure Set_CombineTangentialElements(pVal: WordBool); safecall;
    function Get_DxfSpecial: Integer; safecall;
    procedure Set_DxfSpecial(pVal: Integer); safecall;
    function Get_InputText: WordBool; safecall;
    procedure Set_InputText(pVal: WordBool); safecall;
    function Get_IgnorePolylineWidth: WordBool; safecall;
    procedure Set_IgnorePolylineWidth(pVal: WordBool); safecall;
    function Get_UseColors: WordBool; safecall;
    procedure Set_UseColors(pVal: WordBool); safecall;
    function Get_Join3DPolylines: WordBool; safecall;
    procedure Set_Join3DPolylines(pVal: WordBool); safecall;
    function Get_UseLayerVisibility: WordBool; safecall;
    procedure Set_UseLayerVisibility(pVal: WordBool); safecall;
    function Get_ModelSpaceOnly: WordBool; safecall;
    procedure Set_ModelSpaceOnly(pVal: WordBool); safecall;
    function Get_DXFDWGTranslator: AcamDXFDWGTranslator; safecall;
    procedure Set_DXFDWGTranslator(pVal: AcamDXFDWGTranslator); safecall;
    function Get_IGESTranslator: AcamIgesTranslator; safecall;
    procedure Set_IGESTranslator(pVal: AcamIgesTranslator); safecall;
    function Get_STEPTranslator: AcamStepTranslator; safecall;
    procedure Set_STEPTranslator(pVal: AcamStepTranslator); safecall;
    function Get_Font: WideString; safecall;
    procedure Set_Font(const pVal: WideString); safecall;
    function Get_IgnoreExistingWorkPlanes: WordBool; safecall;
    procedure Set_IgnoreExistingWorkPlanes(pVal: WordBool); safecall;
    procedure GetLastUsedSettings; safecall;
    property BreakTol: Double read Get_BreakTol write Set_BreakTol;
    property CombineTangentialElements: WordBool read Get_CombineTangentialElements write Set_CombineTangentialElements;
    property DxfSpecial: Integer read Get_DxfSpecial write Set_DxfSpecial;
    property InputText: WordBool read Get_InputText write Set_InputText;
    property IgnorePolylineWidth: WordBool read Get_IgnorePolylineWidth write Set_IgnorePolylineWidth;
    property UseColors: WordBool read Get_UseColors write Set_UseColors;
    property Join3DPolylines: WordBool read Get_Join3DPolylines write Set_Join3DPolylines;
    property UseLayerVisibility: WordBool read Get_UseLayerVisibility write Set_UseLayerVisibility;
    property ModelSpaceOnly: WordBool read Get_ModelSpaceOnly write Set_ModelSpaceOnly;
    property DXFDWGTranslator: AcamDXFDWGTranslator read Get_DXFDWGTranslator write Set_DXFDWGTranslator;
    property IGESTranslator: AcamIgesTranslator read Get_IGESTranslator write Set_IGESTranslator;
    property STEPTranslator: AcamStepTranslator read Get_STEPTranslator write Set_STEPTranslator;
    property Font: WideString read Get_Font write Set_Font;
    property IgnoreExistingWorkPlanes: WordBool read Get_IgnoreExistingWorkPlanes write Set_IgnoreExistingWorkPlanes;
  end;

// *********************************************************************//
// DispIntf:  ICadInputSettingsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {CBA3E9D2-4A22-11D2-9874-00104B4AF281}
// *********************************************************************//
  ICadInputSettingsDisp = dispinterface
    ['{CBA3E9D2-4A22-11D2-9874-00104B4AF281}']
    property BreakTol: Double dispid 1;
    property CombineTangentialElements: WordBool dispid 2;
    property DxfSpecial: Integer dispid 3;
    property InputText: WordBool dispid 4;
    property IgnorePolylineWidth: WordBool dispid 5;
    property UseColors: WordBool dispid 6;
    property Join3DPolylines: WordBool dispid 7;
    property UseLayerVisibility: WordBool dispid 8;
    property ModelSpaceOnly: WordBool dispid 9;
    property DXFDWGTranslator: AcamDXFDWGTranslator dispid 10;
    property IGESTranslator: AcamIgesTranslator dispid 11;
    property STEPTranslator: AcamStepTranslator dispid 12;
    property Font: WideString dispid 13;
    property IgnoreExistingWorkPlanes: WordBool dispid 14;
    procedure GetLastUsedSettings; dispid 15;
  end;

// *********************************************************************//
// Interface: IFrame
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {0691D8C8-4AE8-11D2-9876-00104B4AF281}
// *********************************************************************//
  IFrame = interface(IDispatch)
    ['{0691D8C8-4AE8-11D2-9876-00104B4AF281}']
    function AddMenuItem(const ItemName: WideString; const Function_: WideString): WordBool; safecall;
    function ReadTextFile(const FileName: WideString; DollarNumber: Integer; Index: Smallint): WideString; safecall;
    procedure ShowProgressBox(const Title: WideString; const Text: WideString); safecall;
    procedure SetProgressText(const Text: WideString); safecall;
    procedure CloseProgressBox; safecall;
    function AddMenuItem2(const ItemName: WideString; const Function_: WideString; 
                          Location: AcamMenuLocation; const MenuName: WideString): WordBool; safecall;
    function InputFloatDialog(const Title: WideString; const Prompt: WideString; Flags: AcamFloat; 
                              var Value: Single): WordBool; safecall;
    function InputIntegerDialog(const Title: WideString; const Prompt: WideString; 
                                Flags: AcamFloat; var Value: Integer): WordBool; safecall;
    function AddMenuItem3(const ItemName: WideString; const Function_: WideString; 
                          Location: AcamMenuLocation; const MenuName: WideString; 
                          const PopupName: WideString): WordBool; safecall;
    function Evaluate(const Expression: WideString): Double; safecall;
    function Get_PathOfThisAddin: WideString; safecall;
    procedure RegisterImportFunction(const FileTypeName: WideString; 
                                     const FileExtensions: WideString; const Function_: WideString); safecall;
    procedure RegisterObjectHandler(const ObjectName: WideString); safecall;
    procedure AddTitleText(const Text: WideString); safecall;
    procedure RemoveTitleText(const Text: WideString); safecall;
    procedure RemoveCommand(Id: AcamCommand); safecall;
    procedure RemoveMenu(Id: AcamCommand); safecall;
    procedure RunCommand(Id: AcamCommand); safecall;
    function AddMenuItem4(const ItemName: WideString; const Function_: WideString; 
                          Location: AcamCommand; After: WordBool; const PopupName: WideString): WordBool; safecall;
    procedure AddButton(BarID: AcamButtonBar; const BmpFileName: WideString; CommandID: SYSINT); safecall;
    function Get_LastMenuCommandID: Integer; safecall;
    function CreateButtonBar(const Name: WideString): Integer; safecall;
    procedure AddProjectBarPage(Hwnd: Integer; const Name: WideString; HBITMAP: Integer); safecall;
    procedure RemoveProjectBarPage(Hwnd: Integer); safecall;
    procedure ShowProjectBarPage(Hwnd: Integer); safecall;
    function Get_ProjectBarVisible: WordBool; safecall;
    procedure Set_ProjectBarVisible(pVal: WordBool); safecall;
    procedure Set_ProjectBarUpdating(pVal: WordBool); safecall;
    function Get_WindowHandle: Integer; safecall;
    function Get_ViewWindowHandle: Integer; safecall;
    function Get_ClearBeforeCadInput: WordBool; safecall;
    function Get_OutputNcVisibleOnly: WordBool; safecall;
    procedure ExitNewMessageLoop; safecall;
    function Get_InNewMessageLoop: WordBool; safecall;
    procedure PostCommand(Id: AcamCommand); safecall;
    function AddCommand(const Function_: WideString): Integer; safecall;
    function Get_ProjectBarUpdating: WordBool; safecall;
    function GetMenuItemID(const Name: WideString): Integer; safecall;
    procedure SetEvaluateParameter(const Name: WideString; Value: Double); safecall;
    procedure ClearEvaluateParameters; safecall;
    procedure SaveWindowLayout(const FileName: WideString); safecall;
    procedure LoadWindowLayout(const FileName: WideString); safecall;
    procedure CallEventFunction(const FunctionName: WideString); safecall;
    function Get_PathOfThisAddin2: WideString; safecall;
    procedure RegisterImportFunction2(const FileTypeName: WideString; 
                                      const FileExtensions: WideString; 
                                      const Function_: WideString; const CheckFunction: WideString); safecall;
    function GetProjectBarPage(Type_: AcamProjectBarPage): Integer; safecall;
    procedure RegisterExportFunction(const FileTypeName: WideString; 
                                     const FileExtension: WideString; const Function_: WideString); safecall;
    function AddMenuItem32(const ItemName: WideString; const Function_: WideString; 
                           Location: AcamMenuLocation; const MenuName: WideString; 
                           const PopupName: WideString; CmdNumber: SYSINT): WordBool; safecall;
    function AddMenuItem42(const ItemName: WideString; const Function_: WideString; 
                           Location: AcamCommand; After: WordBool; const PopupName: WideString; 
                           CmdNumber: SYSINT): WordBool; safecall;
    procedure FinishButtonBar(BarID: AcamButtonBar); safecall;
    procedure SaveXTB(const FileName: WideString); safecall;
    function ReadTextFile2(const FileName: WideString; DollarNumber: Integer; Index: Smallint; 
                           Flags: Integer): WideString; safecall;
    function CreateCommandItem: ICommandItem; safecall;
    function AddMenuItem43(const ItemName: WideString; const CmdName: WideString; 
                           Location: AcamCommand; After: WordBool; const PopupName: WideString; 
                           CmdNumber: SYSINT; const CommandItem: ICommandItem): WordBool; safecall;
    function AddMenuItem33(const ItemName: WideString; const CmdName: WideString; 
                           Location: AcamMenuLocation; const MenuName: WideString; 
                           const PopupName: WideString; CmdNumber: SYSINT; 
                           const CommandItem: ICommandItem): WordBool; safecall;
    procedure CommandMakesNoChanges(CommandID: SYSINT); safecall;
    procedure CommandAllowActiveCommand(CommandID: SYSINT); safecall;
    function Get_RibbonBarInterface: WordBool; safecall;
    function ShowFeedsOnlyDialog(const MillData: IMillData; const MillTool: IMillTool; 
                                 InitMillData: WordBool; ShowOpNum: WordBool): WordBool; safecall;
    function AddCommandToRibbonBar(Id: AcamCommand; const TabName: WideString; 
                                   const GroupName: WideString; GroupPosition: SYSINT; 
                                   Style: AcamRibbonButtonStyle): WordBool; safecall;
    function AddPopupMenuToRibbonBar(Id: AcamRibbonPopup; const TabName: WideString; 
                                     const GroupName: WideString; GroupPosition: SYSINT; 
                                     Style: AcamRibbonButtonStyle): WordBool; safecall;
    function AddCommandToQuickAccessToolbar(Id: AcamCommand; Position: SYSINT): WordBool; safecall;
    function AddPopupMenuToQuickAccessToolbar(Id: AcamRibbonPopup; Position: SYSINT): WordBool; safecall;
    function CreateAddInInterface: IAddInInterface; safecall;
    function CreateAddInNotifications: IAddInNotifications; safecall;
    function Get_RibbonBarIconScaling: WordBool; safecall;
    function Get_DialogIconsSize: AcamDialogIconsSize; safecall;
    procedure LogAnalyticsEvent(const EventName: WideString; const Properties: WideString; 
                                const Tags: WideString); safecall;
    function RegisterMessageBarCommand(const cmdCaption: WideString; const Function_: WideString): Integer; safecall;
    procedure ShowMessageBar(iconID: AcamMessageBarIcon; const BoldMessage: WideString; 
                             const MainMessage: WideString; CmdID1: Integer; cmdID2: Integer; 
                             cmdID3: Integer; cmdID4: Integer); safecall;
    procedure HideMessageBar; safecall;
    function Get_AllowModifyingCommands: WordBool; safecall;
    procedure Set_AllowModifyingCommands(pVal: WordBool); safecall;
    function CreateAddInPostInterface: IAddInPostInterface; safecall;
    function Get_DisableShortCutKeys: WordBool; safecall;
    procedure Set_DisableShortCutKeys(pVal: WordBool); safecall;
    property PathOfThisAddin: WideString read Get_PathOfThisAddin;
    property LastMenuCommandID: Integer read Get_LastMenuCommandID;
    property ProjectBarVisible: WordBool read Get_ProjectBarVisible write Set_ProjectBarVisible;
    property ProjectBarUpdating: WordBool read Get_ProjectBarUpdating write Set_ProjectBarUpdating;
    property WindowHandle: Integer read Get_WindowHandle;
    property ViewWindowHandle: Integer read Get_ViewWindowHandle;
    property ClearBeforeCadInput: WordBool read Get_ClearBeforeCadInput;
    property OutputNcVisibleOnly: WordBool read Get_OutputNcVisibleOnly;
    property InNewMessageLoop: WordBool read Get_InNewMessageLoop;
    property PathOfThisAddin2: WideString read Get_PathOfThisAddin2;
    property RibbonBarInterface: WordBool read Get_RibbonBarInterface;
    property RibbonBarIconScaling: WordBool read Get_RibbonBarIconScaling;
    property DialogIconsSize: AcamDialogIconsSize read Get_DialogIconsSize;
    property AllowModifyingCommands: WordBool read Get_AllowModifyingCommands write Set_AllowModifyingCommands;
    property DisableShortCutKeys: WordBool read Get_DisableShortCutKeys write Set_DisableShortCutKeys;
  end;

// *********************************************************************//
// DispIntf:  IFrameDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {0691D8C8-4AE8-11D2-9876-00104B4AF281}
// *********************************************************************//
  IFrameDisp = dispinterface
    ['{0691D8C8-4AE8-11D2-9876-00104B4AF281}']
    function AddMenuItem(const ItemName: WideString; const Function_: WideString): WordBool; dispid 1;
    function ReadTextFile(const FileName: WideString; DollarNumber: Integer; Index: Smallint): WideString; dispid 2;
    procedure ShowProgressBox(const Title: WideString; const Text: WideString); dispid 3;
    procedure SetProgressText(const Text: WideString); dispid 4;
    procedure CloseProgressBox; dispid 5;
    function AddMenuItem2(const ItemName: WideString; const Function_: WideString; 
                          Location: AcamMenuLocation; const MenuName: WideString): WordBool; dispid 6;
    function InputFloatDialog(const Title: WideString; const Prompt: WideString; Flags: AcamFloat; 
                              var Value: Single): WordBool; dispid 7;
    function InputIntegerDialog(const Title: WideString; const Prompt: WideString; 
                                Flags: AcamFloat; var Value: Integer): WordBool; dispid 8;
    function AddMenuItem3(const ItemName: WideString; const Function_: WideString; 
                          Location: AcamMenuLocation; const MenuName: WideString; 
                          const PopupName: WideString): WordBool; dispid 9;
    function Evaluate(const Expression: WideString): Double; dispid 10;
    property PathOfThisAddin: WideString readonly dispid 11;
    procedure RegisterImportFunction(const FileTypeName: WideString; 
                                     const FileExtensions: WideString; const Function_: WideString); dispid 12;
    procedure RegisterObjectHandler(const ObjectName: WideString); dispid 13;
    procedure AddTitleText(const Text: WideString); dispid 14;
    procedure RemoveTitleText(const Text: WideString); dispid 15;
    procedure RemoveCommand(Id: AcamCommand); dispid 16;
    procedure RemoveMenu(Id: AcamCommand); dispid 17;
    procedure RunCommand(Id: AcamCommand); dispid 18;
    function AddMenuItem4(const ItemName: WideString; const Function_: WideString; 
                          Location: AcamCommand; After: WordBool; const PopupName: WideString): WordBool; dispid 19;
    procedure AddButton(BarID: AcamButtonBar; const BmpFileName: WideString; CommandID: SYSINT); dispid 20;
    property LastMenuCommandID: Integer readonly dispid 21;
    function CreateButtonBar(const Name: WideString): Integer; dispid 22;
    procedure AddProjectBarPage(Hwnd: Integer; const Name: WideString; HBITMAP: Integer); dispid 23;
    procedure RemoveProjectBarPage(Hwnd: Integer); dispid 24;
    procedure ShowProjectBarPage(Hwnd: Integer); dispid 25;
    property ProjectBarVisible: WordBool dispid 26;
    property ProjectBarUpdating: WordBool dispid 27;
    property WindowHandle: Integer readonly dispid 28;
    property ViewWindowHandle: Integer readonly dispid 29;
    property ClearBeforeCadInput: WordBool readonly dispid 30;
    property OutputNcVisibleOnly: WordBool readonly dispid 31;
    procedure ExitNewMessageLoop; dispid 32;
    property InNewMessageLoop: WordBool readonly dispid 33;
    procedure PostCommand(Id: AcamCommand); dispid 34;
    function AddCommand(const Function_: WideString): Integer; dispid 35;
    function GetMenuItemID(const Name: WideString): Integer; dispid 36;
    procedure SetEvaluateParameter(const Name: WideString; Value: Double); dispid 37;
    procedure ClearEvaluateParameters; dispid 38;
    procedure SaveWindowLayout(const FileName: WideString); dispid 39;
    procedure LoadWindowLayout(const FileName: WideString); dispid 40;
    procedure CallEventFunction(const FunctionName: WideString); dispid 41;
    property PathOfThisAddin2: WideString readonly dispid 43;
    procedure RegisterImportFunction2(const FileTypeName: WideString; 
                                      const FileExtensions: WideString; 
                                      const Function_: WideString; const CheckFunction: WideString); dispid 44;
    function GetProjectBarPage(Type_: AcamProjectBarPage): Integer; dispid 45;
    procedure RegisterExportFunction(const FileTypeName: WideString; 
                                     const FileExtension: WideString; const Function_: WideString); dispid 46;
    function AddMenuItem32(const ItemName: WideString; const Function_: WideString; 
                           Location: AcamMenuLocation; const MenuName: WideString; 
                           const PopupName: WideString; CmdNumber: SYSINT): WordBool; dispid 47;
    function AddMenuItem42(const ItemName: WideString; const Function_: WideString; 
                           Location: AcamCommand; After: WordBool; const PopupName: WideString; 
                           CmdNumber: SYSINT): WordBool; dispid 48;
    procedure FinishButtonBar(BarID: AcamButtonBar); dispid 49;
    procedure SaveXTB(const FileName: WideString); dispid 50;
    function ReadTextFile2(const FileName: WideString; DollarNumber: Integer; Index: Smallint; 
                           Flags: Integer): WideString; dispid 51;
    function CreateCommandItem: ICommandItem; dispid 52;
    function AddMenuItem43(const ItemName: WideString; const CmdName: WideString; 
                           Location: AcamCommand; After: WordBool; const PopupName: WideString; 
                           CmdNumber: SYSINT; const CommandItem: ICommandItem): WordBool; dispid 53;
    function AddMenuItem33(const ItemName: WideString; const CmdName: WideString; 
                           Location: AcamMenuLocation; const MenuName: WideString; 
                           const PopupName: WideString; CmdNumber: SYSINT; 
                           const CommandItem: ICommandItem): WordBool; dispid 54;
    procedure CommandMakesNoChanges(CommandID: SYSINT); dispid 55;
    procedure CommandAllowActiveCommand(CommandID: SYSINT); dispid 56;
    property RibbonBarInterface: WordBool readonly dispid 57;
    function ShowFeedsOnlyDialog(const MillData: IMillData; const MillTool: IMillTool; 
                                 InitMillData: WordBool; ShowOpNum: WordBool): WordBool; dispid 58;
    function AddCommandToRibbonBar(Id: AcamCommand; const TabName: WideString; 
                                   const GroupName: WideString; GroupPosition: SYSINT; 
                                   Style: AcamRibbonButtonStyle): WordBool; dispid 59;
    function AddPopupMenuToRibbonBar(Id: AcamRibbonPopup; const TabName: WideString; 
                                     const GroupName: WideString; GroupPosition: SYSINT; 
                                     Style: AcamRibbonButtonStyle): WordBool; dispid 60;
    function AddCommandToQuickAccessToolbar(Id: AcamCommand; Position: SYSINT): WordBool; dispid 61;
    function AddPopupMenuToQuickAccessToolbar(Id: AcamRibbonPopup; Position: SYSINT): WordBool; dispid 62;
    function CreateAddInInterface: IAddInInterface; dispid 63;
    function CreateAddInNotifications: IAddInNotifications; dispid 64;
    property RibbonBarIconScaling: WordBool readonly dispid 65;
    property DialogIconsSize: AcamDialogIconsSize readonly dispid 66;
    procedure LogAnalyticsEvent(const EventName: WideString; const Properties: WideString; 
                                const Tags: WideString); dispid 67;
    function RegisterMessageBarCommand(const cmdCaption: WideString; const Function_: WideString): Integer; dispid 68;
    procedure ShowMessageBar(iconID: AcamMessageBarIcon; const BoldMessage: WideString; 
                             const MainMessage: WideString; CmdID1: Integer; cmdID2: Integer; 
                             cmdID3: Integer; cmdID4: Integer); dispid 69;
    procedure HideMessageBar; dispid 70;
    property AllowModifyingCommands: WordBool dispid 71;
    function CreateAddInPostInterface: IAddInPostInterface; dispid 72;
    property DisableShortCutKeys: WordBool dispid 73;
  end;

// *********************************************************************//
// Interface: ICommandItem
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {69FA97B3-058A-48FB-9452-9885690B060F}
// *********************************************************************//
  ICommandItem = interface(IDispatch)
    ['{69FA97B3-058A-48FB-9452-9885690B060F}']
  end;

// *********************************************************************//
// DispIntf:  ICommandItemDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {69FA97B3-058A-48FB-9452-9885690B060F}
// *********************************************************************//
  ICommandItemDisp = dispinterface
    ['{69FA97B3-058A-48FB-9452-9885690B060F}']
  end;

// *********************************************************************//
// Interface: IAddInInterface
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {8BB17353-A551-49FC-9A28-FC7D7A8FF6E9}
// *********************************************************************//
  IAddInInterface = interface(IDispatch)
    ['{8BB17353-A551-49FC-9A28-FC7D7A8FF6E9}']
  end;

// *********************************************************************//
// DispIntf:  IAddInInterfaceDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {8BB17353-A551-49FC-9A28-FC7D7A8FF6E9}
// *********************************************************************//
  IAddInInterfaceDisp = dispinterface
    ['{8BB17353-A551-49FC-9A28-FC7D7A8FF6E9}']
  end;

// *********************************************************************//
// Interface: IAddInNotifications
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {690F4EB7-8AE4-45CB-8D37-9F82EBC782A5}
// *********************************************************************//
  IAddInNotifications = interface(IDispatch)
    ['{690F4EB7-8AE4-45CB-8D37-9F82EBC782A5}']
  end;

// *********************************************************************//
// DispIntf:  IAddInNotificationsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {690F4EB7-8AE4-45CB-8D37-9F82EBC782A5}
// *********************************************************************//
  IAddInNotificationsDisp = dispinterface
    ['{690F4EB7-8AE4-45CB-8D37-9F82EBC782A5}']
  end;

// *********************************************************************//
// Interface: IAddInPostInterface
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {7DED3157-7BDE-4C7D-AAF2-2FAA7E8E458A}
// *********************************************************************//
  IAddInPostInterface = interface(IDispatch)
    ['{7DED3157-7BDE-4C7D-AAF2-2FAA7E8E458A}']
  end;

// *********************************************************************//
// DispIntf:  IAddInPostInterfaceDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {7DED3157-7BDE-4C7D-AAF2-2FAA7E8E458A}
// *********************************************************************//
  IAddInPostInterfaceDisp = dispinterface
    ['{7DED3157-7BDE-4C7D-AAF2-2FAA7E8E458A}']
  end;

// *********************************************************************//
// Interface: IMachiningDefaults
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {9E4A84DD-D691-4487-A5B0-074A3C465368}
// *********************************************************************//
  IMachiningDefaults = interface(IDispatch)
    ['{9E4A84DD-D691-4487-A5B0-074A3C465368}']
    function Get_SafeRapidLevel: Single; safecall;
    function Get_RapidDownTo: Single; safecall;
    function Get_WidthOfCutContourPocket: Single; safecall;
    function Get_WidthOfCutLinearPocket: Single; safecall;
    function Get_WidthOfCutResidualContourPocket: Single; safecall;
    property SafeRapidLevel: Single read Get_SafeRapidLevel;
    property RapidDownTo: Single read Get_RapidDownTo;
    property WidthOfCutContourPocket: Single read Get_WidthOfCutContourPocket;
    property WidthOfCutLinearPocket: Single read Get_WidthOfCutLinearPocket;
    property WidthOfCutResidualContourPocket: Single read Get_WidthOfCutResidualContourPocket;
  end;

// *********************************************************************//
// DispIntf:  IMachiningDefaultsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {9E4A84DD-D691-4487-A5B0-074A3C465368}
// *********************************************************************//
  IMachiningDefaultsDisp = dispinterface
    ['{9E4A84DD-D691-4487-A5B0-074A3C465368}']
    property SafeRapidLevel: Single readonly dispid 1;
    property RapidDownTo: Single readonly dispid 2;
    property WidthOfCutContourPocket: Single readonly dispid 3;
    property WidthOfCutLinearPocket: Single readonly dispid 4;
    property WidthOfCutResidualContourPocket: Single readonly dispid 5;
  end;

// *********************************************************************//
// Interface: IThreadDefinition
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {3E649B2C-BFDF-430C-85AC-F10BDA83F8C4}
// *********************************************************************//
  IThreadDefinition = interface(IDispatch)
    ['{3E649B2C-BFDF-430C-85AC-F10BDA83F8C4}']
    procedure Set_Diameter(Param1: Single); safecall;
    procedure Set_Angle(Param1: Single); safecall;
    procedure Set_Depth(Param1: Single); safecall;
    procedure Set_Pitch(Param1: Single); safecall;
    procedure Set_TPI(Param1: Single); safecall;
    procedure SaveAs(const FileName: WideString); safecall;
    property Diameter: Single write Set_Diameter;
    property Angle: Single write Set_Angle;
    property Depth: Single write Set_Depth;
    property Pitch: Single write Set_Pitch;
    property TPI: Single write Set_TPI;
  end;

// *********************************************************************//
// DispIntf:  IThreadDefinitionDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {3E649B2C-BFDF-430C-85AC-F10BDA83F8C4}
// *********************************************************************//
  IThreadDefinitionDisp = dispinterface
    ['{3E649B2C-BFDF-430C-85AC-F10BDA83F8C4}']
    property Diameter: Single writeonly dispid 1;
    property Angle: Single writeonly dispid 2;
    property Depth: Single writeonly dispid 3;
    property Pitch: Single writeonly dispid 4;
    property TPI: Single writeonly dispid 5;
    procedure SaveAs(const FileName: WideString); dispid 6;
  end;

// *********************************************************************//
// Interface: IMillStyles
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {8B094028-8953-4FF0-8620-AD702F3BC43B}
// *********************************************************************//
  IMillStyles = interface(IDispatch)
    ['{8B094028-8953-4FF0-8620-AD702F3BC43B}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: OleVariant): IMillStyle; safecall;
    function Get_Count: Integer; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
  end;

// *********************************************************************//
// DispIntf:  IMillStylesDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {8B094028-8953-4FF0-8620-AD702F3BC43B}
// *********************************************************************//
  IMillStylesDisp = dispinterface
    ['{8B094028-8953-4FF0-8620-AD702F3BC43B}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: OleVariant): IMillStyle; dispid 0;
    property Count: Integer readonly dispid 1;
  end;

// *********************************************************************//
// Interface: IMillStyle
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {9CD483EC-5857-4E51-983B-E12E3BF05A1A}
// *********************************************************************//
  IMillStyle = interface(IDispatch)
    ['{9CD483EC-5857-4E51-983B-E12E3BF05A1A}']
    function Get_MillSubStyles: IMillSubStyles; safecall;
    function Get_FileName: WideString; safecall;
    procedure Apply; safecall;
    procedure AddOp(const McData: IMillData; const Tool: IMillTool; const Lead: ILeadData); safecall;
    procedure SaveAs(const FileName: WideString); safecall;
    function Get_LayerGeometry: WideString; safecall;
    procedure Set_LayerGeometry(const pVal: WideString); safecall;
    function Get_Name: WideString; safecall;
    procedure Set_ShowProgressBox(Param1: WordBool); safecall;
    procedure ApplyToSelectedGeometries; safecall;
    procedure ApplyToAssignedLayer; safecall;
    procedure ApplyToLayer(const Layer: ILayer); safecall;
    procedure Set_Attribute(const Index: WideString; Param2: OleVariant); safecall;
    property MillSubStyles: IMillSubStyles read Get_MillSubStyles;
    property FileName: WideString read Get_FileName;
    property LayerGeometry: WideString read Get_LayerGeometry write Set_LayerGeometry;
    property Name: WideString read Get_Name;
    property ShowProgressBox: WordBool write Set_ShowProgressBox;
    property Attribute[const Index: WideString]: OleVariant write Set_Attribute;
  end;

// *********************************************************************//
// DispIntf:  IMillStyleDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {9CD483EC-5857-4E51-983B-E12E3BF05A1A}
// *********************************************************************//
  IMillStyleDisp = dispinterface
    ['{9CD483EC-5857-4E51-983B-E12E3BF05A1A}']
    property MillSubStyles: IMillSubStyles readonly dispid 1;
    property FileName: WideString readonly dispid 2;
    procedure Apply; dispid 3;
    procedure AddOp(const McData: IMillData; const Tool: IMillTool; const Lead: ILeadData); dispid 4;
    procedure SaveAs(const FileName: WideString); dispid 5;
    property LayerGeometry: WideString dispid 6;
    property Name: WideString readonly dispid 7;
    property ShowProgressBox: WordBool writeonly dispid 8;
    procedure ApplyToSelectedGeometries; dispid 9;
    procedure ApplyToAssignedLayer; dispid 10;
    procedure ApplyToLayer(const Layer: ILayer); dispid 11;
    property Attribute[const Index: WideString]: OleVariant writeonly dispid 12;
  end;

// *********************************************************************//
// Interface: IMillSubStyles
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {9D5C996E-EED5-4F87-B9E3-C538903BD472}
// *********************************************************************//
  IMillSubStyles = interface(IDispatch)
    ['{9D5C996E-EED5-4F87-B9E3-C538903BD472}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: Integer): IMillSubStyle; safecall;
    function Get_Count: Integer; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
  end;

// *********************************************************************//
// DispIntf:  IMillSubStylesDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {9D5C996E-EED5-4F87-B9E3-C538903BD472}
// *********************************************************************//
  IMillSubStylesDisp = dispinterface
    ['{9D5C996E-EED5-4F87-B9E3-C538903BD472}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: Integer): IMillSubStyle; dispid 0;
    property Count: Integer readonly dispid 1;
  end;

// *********************************************************************//
// Interface: IMillSubStyle
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {EEFAE870-5F85-4487-B81F-88A3F45C4C15}
// *********************************************************************//
  IMillSubStyle = interface(IDispatch)
    ['{EEFAE870-5F85-4487-B81F-88A3F45C4C15}']
    function GetMillData: IMillData; safecall;
    function Get_Tool: IMillTool; safecall;
    procedure Set_Tool(const pVal: IMillTool); safecall;
    procedure SetMillData(const MD: IMillData); safecall;
    function Get_LayerBoundary: WideString; safecall;
    procedure Set_LayerBoundary(const pVal: WideString); safecall;
    function Get_LayerPoints: WideString; safecall;
    procedure Set_LayerPoints(const pVal: WideString); safecall;
    function Get_LayerGeometry: WideString; safecall;
    procedure Set_LayerGeometry(const pVal: WideString); safecall;
    function GetLeadData: ILeadData; safecall;
    procedure SetLeadData(const LD: ILeadData); safecall;
    function GetLeadData3D: ILeadData3D; safecall;
    procedure SetLeadData3D(const LD: ILeadData3D); safecall;
    function ShowDialogBox: WordBool; safecall;
    function Get_Name: WideString; safecall;
    property Tool: IMillTool read Get_Tool write Set_Tool;
    property LayerBoundary: WideString read Get_LayerBoundary write Set_LayerBoundary;
    property LayerPoints: WideString read Get_LayerPoints write Set_LayerPoints;
    property LayerGeometry: WideString read Get_LayerGeometry write Set_LayerGeometry;
    property Name: WideString read Get_Name;
  end;

// *********************************************************************//
// DispIntf:  IMillSubStyleDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {EEFAE870-5F85-4487-B81F-88A3F45C4C15}
// *********************************************************************//
  IMillSubStyleDisp = dispinterface
    ['{EEFAE870-5F85-4487-B81F-88A3F45C4C15}']
    function GetMillData: IMillData; dispid 1;
    property Tool: IMillTool dispid 2;
    procedure SetMillData(const MD: IMillData); dispid 3;
    property LayerBoundary: WideString dispid 4;
    property LayerPoints: WideString dispid 5;
    property LayerGeometry: WideString dispid 6;
    function GetLeadData: ILeadData; dispid 7;
    procedure SetLeadData(const LD: ILeadData); dispid 8;
    function GetLeadData3D: ILeadData3D; dispid 9;
    procedure SetLeadData3D(const LD: ILeadData3D); dispid 10;
    function ShowDialogBox: WordBool; dispid 11;
    property Name: WideString readonly dispid 12;
  end;

// *********************************************************************//
// Interface: IPostConfigure
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {BDD0ABDF-A914-4898-8D17-BB0C4B7810E9}
// *********************************************************************//
  IPostConfigure = interface(IDispatch)
    ['{BDD0ABDF-A914-4898-8D17-BB0C4B7810E9}']
    procedure Set_ModalText(const pVal: WideString); safecall;
    procedure Set_ModalAbsoluteValues(const pVal: WideString); safecall;
    procedure Set_ModalIncrementalValues(const pVal: WideString); safecall;
    procedure Set_NeedPlusSigns(pVal: WordBool); safecall;
    procedure Set_DecimalSeparator(pVal: AcamPostDecimalSeparator); safecall;
    procedure Set_SubroutinesAtEnd(pVal: WordBool); safecall;
    procedure Set_LimitArcs(pVal: AcamPostLimitArcs); safecall;
    procedure Set_HelicalArcsAsLines(pVal: WordBool); safecall;
    procedure Set_Wire4AxisArcsAsLines(pVal: WordBool); safecall;
    procedure Set_PlanarArcsAsLines(pVal: AcamPostPlanarArcsAsLines); safecall;
    procedure Set_MaximumArcRadius(pVal: Double); safecall;
    procedure Set_ArcChordTolerance(pVal: Double); safecall;
    procedure Set_CAxisArcsAndLinesAsLines(pVal: AcamPostCAxisLines); safecall;
    procedure Set_SuppressComments(pVal: WordBool); safecall;
    procedure Set_LatheAX(pVal: AcamPostLatheAX); safecall;
    procedure Set_LatheCycleIgnoreUndercuts(pVal: WordBool); safecall;
    procedure Set_LatheEdgeTip(pVal: WordBool); safecall;
    procedure Set_FiveAxisProgramPivot(pVal: WordBool); safecall;
    procedure Set_FiveAxisOffsetFromPivotPointX(pVal: Double); safecall;
    procedure Set_FiveAxisOffsetFromPivotPointY(pVal: Double); safecall;
    procedure Set_FiveAxisToolHolderLength(pVal: Double); safecall;
    procedure Set_FiveAxisToolMaxAngle(pVal: Double); safecall;
    procedure Set_FiveAxisToolMaxAngleChange(pVal: Double); safecall;
    procedure Set_HorizontalMCCentre(pVal: WordBool); safecall;
    procedure Set_SelectWpToolOrder(pVal: AcamPostSelectWpToolOrder); safecall;
    procedure Set_LocalXorYAxis(pVal: AcamPostLocalXorYAxis); safecall;
    procedure Set_LatheBelowCLXPositive(pVal: WordBool); safecall;
    function Get_SubroutineNumberFormat: IPostFormat; safecall;
    procedure Set_SubroutineStartNumber(pVal: Integer); safecall;
    function Get_LineNumberFormat: IPostFormat; safecall;
    procedure Set_LineStartNumber(pVal: Integer); safecall;
    procedure Set_LineNumberIncrement(pVal: Integer); safecall;
    function Get_XYZNumberFormat: IPostFormat; safecall;
    function Get_ArcCentreNumberFormat: IPostFormat; safecall;
    function Get_SpindleSpeedNumberFormat: IPostFormat; safecall;
    procedure Set_SpindleSpeedMax(pVal: Double); safecall;
    procedure Set_SpindleSpeedRound(pVal: Double); safecall;
    function Get_FeedNumberFormat: IPostFormat; safecall;
    procedure Set_FeedMax(pVal: Double); safecall;
    procedure Set_FeedRound(pVal: Double); safecall;
    function Get_ToolNumberFormat: IPostFormat; safecall;
    function Get_AgieAngleNumberFormat: IPostFormat; safecall;
    procedure Set_RapidXYSpeed(pVal: Double); safecall;
    procedure Set_RapidZSpeed(pVal: Double); safecall;
    procedure Set_ToolChangeTime(pVal: Double); safecall;
    procedure Set_ConstantSurfaceSpeed(const pVal: WideString); safecall;
    procedure Set_ConstantSpindleSpeed(const pVal: WideString); safecall;
    procedure Set_FeedPerMin(const pVal: WideString); safecall;
    procedure Set_FeedPerRev(const pVal: WideString); safecall;
    procedure Set_CWSpindleRotation(const pVal: WideString); safecall;
    procedure Set_CCWSpindleRotation(const pVal: WideString); safecall;
    procedure Set_MCToolCompCancel(const pVal: WideString); safecall;
    procedure Set_MCToolCompLeft(const pVal: WideString); safecall;
    procedure Set_MCToolCompRight(const pVal: WideString); safecall;
    procedure Set_MCToolCompBlendPercent(pVal: Double); safecall;
    procedure Set_MCToolCompAdjustInternalCorners(pVal: WordBool); safecall;
    procedure Set_MCToolCompOnRapidApproach(pVal: WordBool); safecall;
    procedure Set_MCToolComp5Axis(pVal: WordBool); safecall;
    procedure Set_CoolantOff(const pVal: WideString); safecall;
    procedure Set_CoolantMist(const pVal: WideString); safecall;
    procedure Set_CoolantFlood(const pVal: WideString); safecall;
    procedure Set_CoolantThroughTool(const pVal: WideString); safecall;
    function AddUserVariable: IPostUserVariable; safecall;
    procedure SetAttributeIndex(Index: Integer; const Name: WideString); safecall;
    procedure SetFixedSpindleSpeeds(const Str: WideString); safecall;
    function AddUserVariableQuick(const Line: WideString): IPostUserVariable; safecall;
    procedure Set_AllowOutputVisibleOnly(pVal: WordBool); safecall;
    function Get_ModalText: WideString; safecall;
    function Get_ModalAbsoluteValues: WideString; safecall;
    function Get_ModalIncrementalValues: WideString; safecall;
    function Get_NeedPlusSigns: WordBool; safecall;
    function Get_DecimalSeparator: AcamPostDecimalSeparator; safecall;
    function Get_SubroutinesAtEnd: WordBool; safecall;
    function Get_LimitArcs: AcamPostLimitArcs; safecall;
    function Get_HelicalArcsAsLines: WordBool; safecall;
    function Get_Wire4AxisArcsAsLines: WordBool; safecall;
    function Get_PlanarArcsAsLines: AcamPostPlanarArcsAsLines; safecall;
    function Get_MaximumArcRadius: Double; safecall;
    function Get_ArcChordTolerance: Double; safecall;
    function Get_CAxisArcsAndLinesAsLines: AcamPostCAxisLines; safecall;
    function Get_SuppressComments: WordBool; safecall;
    function Get_LatheAX: AcamPostLatheAX; safecall;
    function Get_LatheCycleIgnoreUndercuts: WordBool; safecall;
    function Get_LatheEdgeTip: WordBool; safecall;
    function Get_FiveAxisProgramPivot: WordBool; safecall;
    function Get_FiveAxisOffsetFromPivotPointX: Double; safecall;
    function Get_FiveAxisOffsetFromPivotPointY: Double; safecall;
    function Get_FiveAxisToolHolderLength: Double; safecall;
    function Get_FiveAxisToolMaxAngle: Double; safecall;
    function Get_FiveAxisToolMaxAngleChange: Double; safecall;
    function Get_HorizontalMCCentre: WordBool; safecall;
    function Get_SelectWpToolOrder: AcamPostSelectWpToolOrder; safecall;
    function Get_LocalXorYAxis: AcamPostLocalXorYAxis; safecall;
    function Get_LatheBelowCLXPositive: WordBool; safecall;
    function Get_SubroutineStartNumber: Integer; safecall;
    function Get_LineStartNumber: Integer; safecall;
    function Get_LineNumberIncrement: Integer; safecall;
    function Get_SpindleSpeedMax: Double; safecall;
    function Get_SpindleSpeedRound: Double; safecall;
    function Get_FeedMax: Double; safecall;
    function Get_FeedRound: Double; safecall;
    function Get_RapidXYSpeed: Double; safecall;
    function Get_RapidZSpeed: Double; safecall;
    function Get_ToolChangeTime: Double; safecall;
    function Get_ConstantSurfaceSpeed: WideString; safecall;
    function Get_ConstantSpindleSpeed: WideString; safecall;
    function Get_FeedPerMin: WideString; safecall;
    function Get_FeedPerRev: WideString; safecall;
    function Get_CWSpindleRotation: WideString; safecall;
    function Get_CCWSpindleRotation: WideString; safecall;
    function Get_MCToolCompCancel: WideString; safecall;
    function Get_MCToolCompLeft: WideString; safecall;
    function Get_MCToolCompRight: WideString; safecall;
    function Get_MCToolCompBlendPercent: Double; safecall;
    function Get_MCToolCompAdjustInternalCorners: WordBool; safecall;
    function Get_MCToolCompOnRapidApproach: WordBool; safecall;
    function Get_MCToolComp5Axis: WordBool; safecall;
    function Get_CoolantOff: WideString; safecall;
    function Get_CoolantMist: WideString; safecall;
    function Get_CoolantFlood: WideString; safecall;
    function Get_CoolantThroughTool: WideString; safecall;
    function Get_AllowOutputVisibleOnly: WordBool; safecall;
    procedure Set_Allow5AxisHelicalArcs(pVal: WordBool); safecall;
    function Get_Allow5AxisHelicalArcs: WordBool; safecall;
    procedure Set_AllowPositiveAndNegativeTilt(pVal: WordBool); safecall;
    function Get_AllowPositiveAndNegativeTilt: WordBool; safecall;
    procedure Set_TizTolerance(pVal: Double); safecall;
    function Get_TizTolerance: Double; safecall;
    function Get_Drawing: IDrawing; safecall;
    procedure Set_OutputLatheBySequenceNumber(pVal: WordBool); safecall;
    function Get_OutputLatheBySequenceNumber: WordBool; safecall;
    procedure Set_LatheRapidApproach(pVal: AcamPostRapidApproach); safecall;
    function Get_LatheRapidApproach: AcamPostRapidApproach; safecall;
    procedure Set_LatheRapidRetract(pVal: AcamPostRapidRetract); safecall;
    function Get_LatheRapidRetract: AcamPostRapidRetract; safecall;
    procedure Set_LatheRapidSecurityZ(pVal: Double); safecall;
    function Get_LatheRapidSecurityZ: Double; safecall;
    procedure Set_LatheRapidSecurityX(pVal: Double); safecall;
    function Get_LatheRapidSecurityX: Double; safecall;
    procedure Set_Suppress5AxisFeedCalculation(pVal: WordBool); safecall;
    function Get_Suppress5AxisFeedCalculation: WordBool; safecall;
    procedure Set_LatheCycleUseFinishPass(pVal: WordBool); safecall;
    function Get_LatheCycleUseFinishPass: WordBool; safecall;
    procedure Set_XYRotationReferencePosition(pVal: Double); safecall;
    function Get_XYRotationReferencePosition: Double; safecall;
    procedure Set_SimulationFeedrateMultiplier(pVal: Double); safecall;
    function Get_SimulationFeedrateMultiplier: Double; safecall;
    procedure Set_LatheCycleUseFeedOutDistance(pVal: WordBool); safecall;
    function Get_LatheCycleUseFeedOutDistance: WordBool; safecall;
    procedure Set_AllowManagedRapids(pVal: WordBool); safecall;
    function Get_AllowManagedRapids: WordBool; safecall;
    procedure Set_UsePathAnalyser(pVal: WordBool); safecall;
    function Get_UsePathAnalyser: WordBool; safecall;
    procedure Set_MaxStepLength(pVal: Double); safecall;
    function Get_MaxStepLength: Double; safecall;
    procedure Set_SupportsSimulation(pVal: WordBool); safecall;
    function Get_SupportsSimulation: WordBool; safecall;
    procedure Set_SimulationAlwaysOutputToolpaths(pVal: WordBool); safecall;
    function Get_SimulationAlwaysOutputToolpaths: WordBool; safecall;
    procedure Set_DigitalTwinMC(const pVal: WideString); safecall;
    function Get_DigitalTwinMC: WideString; safecall;
    procedure Set_OpNoteDescription(Index: SYSINT; const pVal: WideString); safecall;
    function Get_OpNoteDescription(Index: SYSINT): WideString; safecall;
    procedure Set_ToolNoteDescription(Index: SYSINT; const pVal: WideString); safecall;
    function Get_ToolNoteDescription(Index: SYSINT): WideString; safecall;
    procedure Set_LatheToolNoteDescription(Index: SYSINT; const pVal: WideString); safecall;
    function Get_LatheToolNoteDescription(Index: SYSINT): WideString; safecall;
    procedure Set_OpNotePromptText(const pVal: WideString); safecall;
    function Get_OpNotePromptText: WideString; safecall;
    procedure Set_ToolNotePromptText(const pVal: WideString); safecall;
    function Get_ToolNotePromptText: WideString; safecall;
    procedure Set_LatheToolNotePromptText(const pVal: WideString); safecall;
    function Get_LatheToolNotePromptText: WideString; safecall;
    procedure Set_NestSheetDatum(pVal: AcamPostNestSheetDatum); safecall;
    function Get_NestSheetDatum: AcamPostNestSheetDatum; safecall;
    procedure Set_AllowManagedCylindricalRapids(pVal: WordBool); safecall;
    function Get_AllowManagedCylindricalRapids: WordBool; safecall;
    procedure Set_OutputSawLocation(pVal: AcamPostOutputSawLocation); safecall;
    function Get_OutputSawLocation: AcamPostOutputSawLocation; safecall;
    property ModalText: WideString read Get_ModalText write Set_ModalText;
    property ModalAbsoluteValues: WideString read Get_ModalAbsoluteValues write Set_ModalAbsoluteValues;
    property ModalIncrementalValues: WideString read Get_ModalIncrementalValues write Set_ModalIncrementalValues;
    property NeedPlusSigns: WordBool read Get_NeedPlusSigns write Set_NeedPlusSigns;
    property DecimalSeparator: AcamPostDecimalSeparator read Get_DecimalSeparator write Set_DecimalSeparator;
    property SubroutinesAtEnd: WordBool read Get_SubroutinesAtEnd write Set_SubroutinesAtEnd;
    property LimitArcs: AcamPostLimitArcs read Get_LimitArcs write Set_LimitArcs;
    property HelicalArcsAsLines: WordBool read Get_HelicalArcsAsLines write Set_HelicalArcsAsLines;
    property Wire4AxisArcsAsLines: WordBool read Get_Wire4AxisArcsAsLines write Set_Wire4AxisArcsAsLines;
    property PlanarArcsAsLines: AcamPostPlanarArcsAsLines read Get_PlanarArcsAsLines write Set_PlanarArcsAsLines;
    property MaximumArcRadius: Double read Get_MaximumArcRadius write Set_MaximumArcRadius;
    property ArcChordTolerance: Double read Get_ArcChordTolerance write Set_ArcChordTolerance;
    property CAxisArcsAndLinesAsLines: AcamPostCAxisLines read Get_CAxisArcsAndLinesAsLines write Set_CAxisArcsAndLinesAsLines;
    property SuppressComments: WordBool read Get_SuppressComments write Set_SuppressComments;
    property LatheAX: AcamPostLatheAX read Get_LatheAX write Set_LatheAX;
    property LatheCycleIgnoreUndercuts: WordBool read Get_LatheCycleIgnoreUndercuts write Set_LatheCycleIgnoreUndercuts;
    property LatheEdgeTip: WordBool read Get_LatheEdgeTip write Set_LatheEdgeTip;
    property FiveAxisProgramPivot: WordBool read Get_FiveAxisProgramPivot write Set_FiveAxisProgramPivot;
    property FiveAxisOffsetFromPivotPointX: Double read Get_FiveAxisOffsetFromPivotPointX write Set_FiveAxisOffsetFromPivotPointX;
    property FiveAxisOffsetFromPivotPointY: Double read Get_FiveAxisOffsetFromPivotPointY write Set_FiveAxisOffsetFromPivotPointY;
    property FiveAxisToolHolderLength: Double read Get_FiveAxisToolHolderLength write Set_FiveAxisToolHolderLength;
    property FiveAxisToolMaxAngle: Double read Get_FiveAxisToolMaxAngle write Set_FiveAxisToolMaxAngle;
    property FiveAxisToolMaxAngleChange: Double read Get_FiveAxisToolMaxAngleChange write Set_FiveAxisToolMaxAngleChange;
    property HorizontalMCCentre: WordBool read Get_HorizontalMCCentre write Set_HorizontalMCCentre;
    property SelectWpToolOrder: AcamPostSelectWpToolOrder read Get_SelectWpToolOrder write Set_SelectWpToolOrder;
    property LocalXorYAxis: AcamPostLocalXorYAxis read Get_LocalXorYAxis write Set_LocalXorYAxis;
    property LatheBelowCLXPositive: WordBool read Get_LatheBelowCLXPositive write Set_LatheBelowCLXPositive;
    property SubroutineNumberFormat: IPostFormat read Get_SubroutineNumberFormat;
    property SubroutineStartNumber: Integer read Get_SubroutineStartNumber write Set_SubroutineStartNumber;
    property LineNumberFormat: IPostFormat read Get_LineNumberFormat;
    property LineStartNumber: Integer read Get_LineStartNumber write Set_LineStartNumber;
    property LineNumberIncrement: Integer read Get_LineNumberIncrement write Set_LineNumberIncrement;
    property XYZNumberFormat: IPostFormat read Get_XYZNumberFormat;
    property ArcCentreNumberFormat: IPostFormat read Get_ArcCentreNumberFormat;
    property SpindleSpeedNumberFormat: IPostFormat read Get_SpindleSpeedNumberFormat;
    property SpindleSpeedMax: Double read Get_SpindleSpeedMax write Set_SpindleSpeedMax;
    property SpindleSpeedRound: Double read Get_SpindleSpeedRound write Set_SpindleSpeedRound;
    property FeedNumberFormat: IPostFormat read Get_FeedNumberFormat;
    property FeedMax: Double read Get_FeedMax write Set_FeedMax;
    property FeedRound: Double read Get_FeedRound write Set_FeedRound;
    property ToolNumberFormat: IPostFormat read Get_ToolNumberFormat;
    property AgieAngleNumberFormat: IPostFormat read Get_AgieAngleNumberFormat;
    property RapidXYSpeed: Double read Get_RapidXYSpeed write Set_RapidXYSpeed;
    property RapidZSpeed: Double read Get_RapidZSpeed write Set_RapidZSpeed;
    property ToolChangeTime: Double read Get_ToolChangeTime write Set_ToolChangeTime;
    property ConstantSurfaceSpeed: WideString read Get_ConstantSurfaceSpeed write Set_ConstantSurfaceSpeed;
    property ConstantSpindleSpeed: WideString read Get_ConstantSpindleSpeed write Set_ConstantSpindleSpeed;
    property FeedPerMin: WideString read Get_FeedPerMin write Set_FeedPerMin;
    property FeedPerRev: WideString read Get_FeedPerRev write Set_FeedPerRev;
    property CWSpindleRotation: WideString read Get_CWSpindleRotation write Set_CWSpindleRotation;
    property CCWSpindleRotation: WideString read Get_CCWSpindleRotation write Set_CCWSpindleRotation;
    property MCToolCompCancel: WideString read Get_MCToolCompCancel write Set_MCToolCompCancel;
    property MCToolCompLeft: WideString read Get_MCToolCompLeft write Set_MCToolCompLeft;
    property MCToolCompRight: WideString read Get_MCToolCompRight write Set_MCToolCompRight;
    property MCToolCompBlendPercent: Double read Get_MCToolCompBlendPercent write Set_MCToolCompBlendPercent;
    property MCToolCompAdjustInternalCorners: WordBool read Get_MCToolCompAdjustInternalCorners write Set_MCToolCompAdjustInternalCorners;
    property MCToolCompOnRapidApproach: WordBool read Get_MCToolCompOnRapidApproach write Set_MCToolCompOnRapidApproach;
    property MCToolComp5Axis: WordBool read Get_MCToolComp5Axis write Set_MCToolComp5Axis;
    property CoolantOff: WideString read Get_CoolantOff write Set_CoolantOff;
    property CoolantMist: WideString read Get_CoolantMist write Set_CoolantMist;
    property CoolantFlood: WideString read Get_CoolantFlood write Set_CoolantFlood;
    property CoolantThroughTool: WideString read Get_CoolantThroughTool write Set_CoolantThroughTool;
    property AllowOutputVisibleOnly: WordBool read Get_AllowOutputVisibleOnly write Set_AllowOutputVisibleOnly;
    property Allow5AxisHelicalArcs: WordBool read Get_Allow5AxisHelicalArcs write Set_Allow5AxisHelicalArcs;
    property AllowPositiveAndNegativeTilt: WordBool read Get_AllowPositiveAndNegativeTilt write Set_AllowPositiveAndNegativeTilt;
    property TizTolerance: Double read Get_TizTolerance write Set_TizTolerance;
    property Drawing: IDrawing read Get_Drawing;
    property OutputLatheBySequenceNumber: WordBool read Get_OutputLatheBySequenceNumber write Set_OutputLatheBySequenceNumber;
    property LatheRapidApproach: AcamPostRapidApproach read Get_LatheRapidApproach write Set_LatheRapidApproach;
    property LatheRapidRetract: AcamPostRapidRetract read Get_LatheRapidRetract write Set_LatheRapidRetract;
    property LatheRapidSecurityZ: Double read Get_LatheRapidSecurityZ write Set_LatheRapidSecurityZ;
    property LatheRapidSecurityX: Double read Get_LatheRapidSecurityX write Set_LatheRapidSecurityX;
    property Suppress5AxisFeedCalculation: WordBool read Get_Suppress5AxisFeedCalculation write Set_Suppress5AxisFeedCalculation;
    property LatheCycleUseFinishPass: WordBool read Get_LatheCycleUseFinishPass write Set_LatheCycleUseFinishPass;
    property XYRotationReferencePosition: Double read Get_XYRotationReferencePosition write Set_XYRotationReferencePosition;
    property SimulationFeedrateMultiplier: Double read Get_SimulationFeedrateMultiplier write Set_SimulationFeedrateMultiplier;
    property LatheCycleUseFeedOutDistance: WordBool read Get_LatheCycleUseFeedOutDistance write Set_LatheCycleUseFeedOutDistance;
    property AllowManagedRapids: WordBool read Get_AllowManagedRapids write Set_AllowManagedRapids;
    property UsePathAnalyser: WordBool read Get_UsePathAnalyser write Set_UsePathAnalyser;
    property MaxStepLength: Double read Get_MaxStepLength write Set_MaxStepLength;
    property SupportsSimulation: WordBool read Get_SupportsSimulation write Set_SupportsSimulation;
    property SimulationAlwaysOutputToolpaths: WordBool read Get_SimulationAlwaysOutputToolpaths write Set_SimulationAlwaysOutputToolpaths;
    property DigitalTwinMC: WideString read Get_DigitalTwinMC write Set_DigitalTwinMC;
    property OpNoteDescription[Index: SYSINT]: WideString read Get_OpNoteDescription write Set_OpNoteDescription;
    property ToolNoteDescription[Index: SYSINT]: WideString read Get_ToolNoteDescription write Set_ToolNoteDescription;
    property LatheToolNoteDescription[Index: SYSINT]: WideString read Get_LatheToolNoteDescription write Set_LatheToolNoteDescription;
    property OpNotePromptText: WideString read Get_OpNotePromptText write Set_OpNotePromptText;
    property ToolNotePromptText: WideString read Get_ToolNotePromptText write Set_ToolNotePromptText;
    property LatheToolNotePromptText: WideString read Get_LatheToolNotePromptText write Set_LatheToolNotePromptText;
    property NestSheetDatum: AcamPostNestSheetDatum read Get_NestSheetDatum write Set_NestSheetDatum;
    property AllowManagedCylindricalRapids: WordBool read Get_AllowManagedCylindricalRapids write Set_AllowManagedCylindricalRapids;
    property OutputSawLocation: AcamPostOutputSawLocation read Get_OutputSawLocation write Set_OutputSawLocation;
  end;

// *********************************************************************//
// DispIntf:  IPostConfigureDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {BDD0ABDF-A914-4898-8D17-BB0C4B7810E9}
// *********************************************************************//
  IPostConfigureDisp = dispinterface
    ['{BDD0ABDF-A914-4898-8D17-BB0C4B7810E9}']
    property ModalText: WideString dispid 1;
    property ModalAbsoluteValues: WideString dispid 2;
    property ModalIncrementalValues: WideString dispid 3;
    property NeedPlusSigns: WordBool dispid 4;
    property DecimalSeparator: AcamPostDecimalSeparator dispid 5;
    property SubroutinesAtEnd: WordBool dispid 6;
    property LimitArcs: AcamPostLimitArcs dispid 7;
    property HelicalArcsAsLines: WordBool dispid 8;
    property Wire4AxisArcsAsLines: WordBool dispid 9;
    property PlanarArcsAsLines: AcamPostPlanarArcsAsLines dispid 10;
    property MaximumArcRadius: Double dispid 11;
    property ArcChordTolerance: Double dispid 12;
    property CAxisArcsAndLinesAsLines: AcamPostCAxisLines dispid 13;
    property SuppressComments: WordBool dispid 14;
    property LatheAX: AcamPostLatheAX dispid 15;
    property LatheCycleIgnoreUndercuts: WordBool dispid 16;
    property LatheEdgeTip: WordBool dispid 17;
    property FiveAxisProgramPivot: WordBool dispid 18;
    property FiveAxisOffsetFromPivotPointX: Double dispid 19;
    property FiveAxisOffsetFromPivotPointY: Double dispid 20;
    property FiveAxisToolHolderLength: Double dispid 21;
    property FiveAxisToolMaxAngle: Double dispid 22;
    property FiveAxisToolMaxAngleChange: Double dispid 23;
    property HorizontalMCCentre: WordBool dispid 24;
    property SelectWpToolOrder: AcamPostSelectWpToolOrder dispid 25;
    property LocalXorYAxis: AcamPostLocalXorYAxis dispid 26;
    property LatheBelowCLXPositive: WordBool dispid 27;
    property SubroutineNumberFormat: IPostFormat readonly dispid 28;
    property SubroutineStartNumber: Integer dispid 29;
    property LineNumberFormat: IPostFormat readonly dispid 30;
    property LineStartNumber: Integer dispid 31;
    property LineNumberIncrement: Integer dispid 32;
    property XYZNumberFormat: IPostFormat readonly dispid 33;
    property ArcCentreNumberFormat: IPostFormat readonly dispid 34;
    property SpindleSpeedNumberFormat: IPostFormat readonly dispid 35;
    property SpindleSpeedMax: Double dispid 36;
    property SpindleSpeedRound: Double dispid 37;
    property FeedNumberFormat: IPostFormat readonly dispid 38;
    property FeedMax: Double dispid 39;
    property FeedRound: Double dispid 40;
    property ToolNumberFormat: IPostFormat readonly dispid 41;
    property AgieAngleNumberFormat: IPostFormat readonly dispid 42;
    property RapidXYSpeed: Double dispid 43;
    property RapidZSpeed: Double dispid 44;
    property ToolChangeTime: Double dispid 45;
    property ConstantSurfaceSpeed: WideString dispid 46;
    property ConstantSpindleSpeed: WideString dispid 47;
    property FeedPerMin: WideString dispid 48;
    property FeedPerRev: WideString dispid 49;
    property CWSpindleRotation: WideString dispid 50;
    property CCWSpindleRotation: WideString dispid 51;
    property MCToolCompCancel: WideString dispid 52;
    property MCToolCompLeft: WideString dispid 53;
    property MCToolCompRight: WideString dispid 54;
    property MCToolCompBlendPercent: Double dispid 55;
    property MCToolCompAdjustInternalCorners: WordBool dispid 56;
    property MCToolCompOnRapidApproach: WordBool dispid 57;
    property MCToolComp5Axis: WordBool dispid 58;
    property CoolantOff: WideString dispid 59;
    property CoolantMist: WideString dispid 60;
    property CoolantFlood: WideString dispid 61;
    property CoolantThroughTool: WideString dispid 62;
    function AddUserVariable: IPostUserVariable; dispid 63;
    procedure SetAttributeIndex(Index: Integer; const Name: WideString); dispid 64;
    procedure SetFixedSpindleSpeeds(const Str: WideString); dispid 65;
    function AddUserVariableQuick(const Line: WideString): IPostUserVariable; dispid 66;
    property AllowOutputVisibleOnly: WordBool dispid 67;
    property Allow5AxisHelicalArcs: WordBool dispid 68;
    property AllowPositiveAndNegativeTilt: WordBool dispid 69;
    property TizTolerance: Double dispid 70;
    property Drawing: IDrawing readonly dispid 71;
    property OutputLatheBySequenceNumber: WordBool dispid 72;
    property LatheRapidApproach: AcamPostRapidApproach dispid 73;
    property LatheRapidRetract: AcamPostRapidRetract dispid 74;
    property LatheRapidSecurityZ: Double dispid 75;
    property LatheRapidSecurityX: Double dispid 76;
    property Suppress5AxisFeedCalculation: WordBool dispid 77;
    property LatheCycleUseFinishPass: WordBool dispid 78;
    property XYRotationReferencePosition: Double dispid 79;
    property SimulationFeedrateMultiplier: Double dispid 80;
    property LatheCycleUseFeedOutDistance: WordBool dispid 81;
    property AllowManagedRapids: WordBool dispid 82;
    property UsePathAnalyser: WordBool dispid 83;
    property MaxStepLength: Double dispid 84;
    property SupportsSimulation: WordBool dispid 85;
    property SimulationAlwaysOutputToolpaths: WordBool dispid 86;
    property DigitalTwinMC: WideString dispid 87;
    property OpNoteDescription[Index: SYSINT]: WideString dispid 88;
    property ToolNoteDescription[Index: SYSINT]: WideString dispid 89;
    property LatheToolNoteDescription[Index: SYSINT]: WideString dispid 90;
    property OpNotePromptText: WideString dispid 91;
    property ToolNotePromptText: WideString dispid 92;
    property LatheToolNotePromptText: WideString dispid 93;
    property NestSheetDatum: AcamPostNestSheetDatum dispid 94;
    property AllowManagedCylindricalRapids: WordBool dispid 95;
    property OutputSawLocation: AcamPostOutputSawLocation dispid 96;
  end;

// *********************************************************************//
// Interface: IPostFormat
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {07B47F36-BF7D-42A3-973E-176F0BE4C5B4}
// *********************************************************************//
  IPostFormat = interface(IDispatch)
    ['{07B47F36-BF7D-42A3-973E-176F0BE4C5B4}']
    procedure Set_Format(pVal: AcamPostNumberFormat); safecall;
    procedure Set_LeadingFigures(pVal: Smallint); safecall;
    procedure Set_FiguresAfterPoint(pVal: Smallint); safecall;
    function Get_Format: AcamPostNumberFormat; safecall;
    function Get_LeadingFigures: Smallint; safecall;
    function Get_FiguresAfterPoint: Smallint; safecall;
    property Format: AcamPostNumberFormat read Get_Format write Set_Format;
    property LeadingFigures: Smallint read Get_LeadingFigures write Set_LeadingFigures;
    property FiguresAfterPoint: Smallint read Get_FiguresAfterPoint write Set_FiguresAfterPoint;
  end;

// *********************************************************************//
// DispIntf:  IPostFormatDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {07B47F36-BF7D-42A3-973E-176F0BE4C5B4}
// *********************************************************************//
  IPostFormatDisp = dispinterface
    ['{07B47F36-BF7D-42A3-973E-176F0BE4C5B4}']
    property Format: AcamPostNumberFormat dispid 1;
    property LeadingFigures: Smallint dispid 2;
    property FiguresAfterPoint: Smallint dispid 3;
  end;

// *********************************************************************//
// Interface: IPostUserVariable
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {58E4401F-125E-4299-8B75-0E042D9ECE98}
// *********************************************************************//
  IPostUserVariable = interface(IDispatch)
    ['{58E4401F-125E-4299-8B75-0E042D9ECE98}']
    procedure Set_Name(const Param1: WideString); safecall;
    procedure Set_Prompt(const Param1: WideString); safecall;
    procedure Set_Text(const Param1: WideString); safecall;
    function Get_Format: IPostFormat; safecall;
    property Name: WideString write Set_Name;
    property Prompt: WideString write Set_Prompt;
    property Text: WideString write Set_Text;
    property Format: IPostFormat read Get_Format;
  end;

// *********************************************************************//
// DispIntf:  IPostUserVariableDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {58E4401F-125E-4299-8B75-0E042D9ECE98}
// *********************************************************************//
  IPostUserVariableDisp = dispinterface
    ['{58E4401F-125E-4299-8B75-0E042D9ECE98}']
    property Name: WideString writeonly dispid 1;
    property Prompt: WideString writeonly dispid 2;
    property Text: WideString writeonly dispid 3;
    property Format: IPostFormat readonly dispid 4;
  end;

// *********************************************************************//
// Interface: IVersionInformation
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {C6137735-D900-403A-AFF5-CED413FC623E}
// *********************************************************************//
  IVersionInformation = interface(IDispatch)
    ['{C6137735-D900-403A-AFF5-CED413FC623E}']
    function Get_String_: WideString; safecall;
    function Get_Major: Integer; safecall;
    function Get_Minor: Integer; safecall;
    function Get_Revision: Integer; safecall;
    function Get_Build: Integer; safecall;
    property String_: WideString read Get_String_;
    property Major: Integer read Get_Major;
    property Minor: Integer read Get_Minor;
    property Revision: Integer read Get_Revision;
    property Build: Integer read Get_Build;
  end;

// *********************************************************************//
// DispIntf:  IVersionInformationDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {C6137735-D900-403A-AFF5-CED413FC623E}
// *********************************************************************//
  IVersionInformationDisp = dispinterface
    ['{C6137735-D900-403A-AFF5-CED413FC623E}']
    property String_: WideString readonly dispid 1;
    property Major: Integer readonly dispid 2;
    property Minor: Integer readonly dispid 3;
    property Revision: Integer readonly dispid 4;
    property Build: Integer readonly dispid 5;
  end;

// *********************************************************************//
// Interface: ILicense
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {214DE706-D211-4A06-84C3-6CB3044A4685}
// *********************************************************************//
  ILicense = interface(IDispatch)
    ['{214DE706-D211-4A06-84C3-6CB3044A4685}']
    function GetAcamModuleLicense(const Name: WideString): Integer; safecall;
    procedure ReleaseLicense(Handle: Integer); safecall;
    function IsFeatureLicensed(const Name: WideString): WordBool; safecall;
    function GetLastError: AcamLicenseError; safecall;
    function GetCustomerName: WideString; safecall;
    function GetAcamOptionLicense(const FileName: WideString): Integer; safecall;
    function GetLicenseServerName: WideString; safecall;
    function GetUpdateExpiryMonth: Integer; safecall;
    function IsOptionLicensed(AccessCode: Integer): WordBool; safecall;
    function GetLicenseDaysToExpire: Integer; safecall;
    function GetMaintenanceExpired: WordBool; safecall;
    function IsNamedOptionLicensed(AccessCode: Integer; const Name: WideString): WordBool; safecall;
  end;

// *********************************************************************//
// DispIntf:  ILicenseDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {214DE706-D211-4A06-84C3-6CB3044A4685}
// *********************************************************************//
  ILicenseDisp = dispinterface
    ['{214DE706-D211-4A06-84C3-6CB3044A4685}']
    function GetAcamModuleLicense(const Name: WideString): Integer; dispid 1;
    procedure ReleaseLicense(Handle: Integer); dispid 2;
    function IsFeatureLicensed(const Name: WideString): WordBool; dispid 3;
    function GetLastError: AcamLicenseError; dispid 4;
    function GetCustomerName: WideString; dispid 5;
    function GetAcamOptionLicense(const FileName: WideString): Integer; dispid 6;
    function GetLicenseServerName: WideString; dispid 7;
    function GetUpdateExpiryMonth: Integer; dispid 8;
    function IsOptionLicensed(AccessCode: Integer): WordBool; dispid 9;
    function GetLicenseDaysToExpire: Integer; dispid 10;
    function GetMaintenanceExpired: WordBool; dispid 11;
    function IsNamedOptionLicensed(AccessCode: Integer; const Name: WideString): WordBool; dispid 12;
  end;

// *********************************************************************//
// Interface: IUncopyableAttribute
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {465D47A0-CF4E-4CF0-96C3-02BA5D6DD992}
// *********************************************************************//
  IUncopyableAttribute = interface(IDispatch)
    ['{465D47A0-CF4E-4CF0-96C3-02BA5D6DD992}']
  end;

// *********************************************************************//
// DispIntf:  IUncopyableAttributeDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {465D47A0-CF4E-4CF0-96C3-02BA5D6DD992}
// *********************************************************************//
  IUncopyableAttributeDisp = dispinterface
    ['{465D47A0-CF4E-4CF0-96C3-02BA5D6DD992}']
  end;

// *********************************************************************//
// Interface: IDrawings
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {3B1E77B8-89A5-426C-8B2D-C736FB3F36AD}
// *********************************************************************//
  IDrawings = interface(IDispatch)
    ['{3B1E77B8-89A5-426C-8B2D-C736FB3F36AD}']
    function Get__NewEnum: IUnknown; safecall;
    function Item(Index: Integer): IDrawing; safecall;
    function Get_Count: Integer; safecall;
    property _NewEnum: IUnknown read Get__NewEnum;
    property Count: Integer read Get_Count;
  end;

// *********************************************************************//
// DispIntf:  IDrawingsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {3B1E77B8-89A5-426C-8B2D-C736FB3F36AD}
// *********************************************************************//
  IDrawingsDisp = dispinterface
    ['{3B1E77B8-89A5-426C-8B2D-C736FB3F36AD}']
    property _NewEnum: IUnknown readonly dispid -4;
    function Item(Index: Integer): IDrawing; dispid 0;
    property Count: Integer readonly dispid 1;
  end;

// *********************************************************************//
// Interface: IParametricSketch
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {DAD31063-D837-4E00-BFE0-0F58E0028F42}
// *********************************************************************//
  IParametricSketch = interface(IDispatch)
    ['{DAD31063-D837-4E00-BFE0-0F58E0028F42}']
    function Get_Variable(const Variable: WideString): Double; safecall;
    procedure Set_Variable(const Variable: WideString; pVal: Double); safecall;
    function GetVariableCount: Integer; safecall;
    function GetVariableName(Index: Integer): WideString; safecall;
    function GetLayerCount: Integer; safecall;
    function GetLayerName(Index: Integer): WideString; safecall;
    property Variable[const Variable: WideString]: Double read Get_Variable write Set_Variable;
  end;

// *********************************************************************//
// DispIntf:  IParametricSketchDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {DAD31063-D837-4E00-BFE0-0F58E0028F42}
// *********************************************************************//
  IParametricSketchDisp = dispinterface
    ['{DAD31063-D837-4E00-BFE0-0F58E0028F42}']
    property Variable[const Variable: WideString]: Double dispid 1;
    function GetVariableCount: Integer; dispid 2;
    function GetVariableName(Index: Integer): WideString; dispid 3;
    function GetLayerCount: Integer; dispid 4;
    function GetLayerName(Index: Integer): WideString; dispid 5;
  end;

// *********************************************************************//
// Interface: IApplicationOptions
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {9090271C-4C30-4C2C-B5A9-1D054CA38DBD}
// *********************************************************************//
  IApplicationOptions = interface(IDispatch)
    ['{9090271C-4C30-4C2C-B5A9-1D054CA38DBD}']
    function Get_MachiningBackgroundProcessing: WordBool; safecall;
    procedure Set_MachiningBackgroundProcessing(pVal: WordBool); safecall;
    property MachiningBackgroundProcessing: WordBool read Get_MachiningBackgroundProcessing write Set_MachiningBackgroundProcessing;
  end;

// *********************************************************************//
// DispIntf:  IApplicationOptionsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {9090271C-4C30-4C2C-B5A9-1D054CA38DBD}
// *********************************************************************//
  IApplicationOptionsDisp = dispinterface
    ['{9090271C-4C30-4C2C-B5A9-1D054CA38DBD}']
    property MachiningBackgroundProcessing: WordBool dispid 1;
  end;

// *********************************************************************//
// Interface: IDragDummy
// Flags:     (4560) Hidden Dual NonExtensible OleAutomation Dispatchable
// GUID:      {58226141-B459-11D2-9931-00104B4AF281}
// *********************************************************************//
  IDragDummy = interface(IDispatch)
    ['{58226141-B459-11D2-9931-00104B4AF281}']
  end;

// *********************************************************************//
// DispIntf:  IDragDummyDisp
// Flags:     (4560) Hidden Dual NonExtensible OleAutomation Dispatchable
// GUID:      {58226141-B459-11D2-9931-00104B4AF281}
// *********************************************************************//
  IDragDummyDisp = dispinterface
    ['{58226141-B459-11D2-9931-00104B4AF281}']
  end;

// *********************************************************************//
// Interface: IPathEx
// Flags:     (144) Hidden NonExtensible
// GUID:      {C86C5060-E245-11D3-B65D-00C0DF227F4A}
// *********************************************************************//
  IPathEx = interface(IUnknown)
    ['{C86C5060-E245-11D3-B65D-00C0DF227F4A}']
    function IntersectWithLineInProc(X1: Double; Y1: Double; X2: Double; Y2: Double; 
                                     IncludeTangents: WordBool; out XIntersection: PDouble1; 
                                     out YIntersection: PDouble1; out NumberIntersections: Integer): HResult; stdcall;
    function ConvertUpDownToElements(const PrevPath: IPath; ChordTolerance: Double; Flags: Integer; 
                                     out pVal: IPath): HResult; stdcall;
  end;

// *********************************************************************//
// Interface: IFrameEx
// Flags:     (144) Hidden NonExtensible
// GUID:      {02F32510-FB5B-49DF-8099-B8F2786E3195}
// *********************************************************************//
  IFrameEx = interface(IUnknown)
    ['{02F32510-FB5B-49DF-8099-B8F2786E3195}']
    function RegisterPreTranslateMessageHook(Hwnd: Integer; Function_: Pointer): HResult; stdcall;
  end;

// *********************************************************************//
// Interface: IPostData
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {D78DBB1C-8A79-4937-817E-C460669C73DC}
// *********************************************************************//
  IPostData = interface(IDispatch)
    ['{D78DBB1C-8A79-4937-817E-C460669C73DC}']
    function Get_FeedType: AcamPostFeedType; safecall;
    procedure Post(const Str: WideString); safecall;
    procedure PostQuick(const Str: WideString); safecall;
    function Get_Tool: IMillTool; safecall;
    function Get_Vars: IPostVariables; safecall;
    function Get_RapidType: AcamPostRapidType; safecall;
    function Get_UserVariable(const Name: WideString): OleVariant; safecall;
    procedure Set_UserVariable(const Name: WideString; pVal: OleVariant); safecall;
    procedure AskUserVariable(const Name: WideString); safecall;
    function Get_DrillRapidAtRPlane: WordBool; safecall;
    function Get_DrillType: AcamPostDrillType; safecall;
    function Get_ArrayVars: IPostArrayVariables; safecall;
    procedure ModalOn(const Items: WideString); safecall;
    procedure ModalOff(const Items: WideString); safecall;
    function Format(Value: Double): WideString; safecall;
    function Evaluate(const Expression: WideString): Double; safecall;
    function Get_WorkPlane: IWorkPlane; safecall;
    function Get_Path: IPath; safecall;
    function Get_Element: IElement; safecall;
    function Get_Drawing: IDrawing; safecall;
    function Get_MoveType: AcamPostMoveType; safecall;
    function Get_LatheCycleType: AcamPostLatheCycleType; safecall;
    function Get_IsListing: WordBool; safecall;
    function Get_OutputFileName: WideString; safecall;
    function Get_PostError: Integer; safecall;
    function Get_CutHoleType: AcamCutHolesType; safecall;
    function Format2(Value: Double; const Format: IPostFormat): WideString; safecall;
    function CreateFormat: IPostFormat; safecall;
    function Get_Simulation: IPostSimulation; safecall;
    function Get_NCVerification: AcamNCVerification; safecall;
    property FeedType: AcamPostFeedType read Get_FeedType;
    property Tool: IMillTool read Get_Tool;
    property Vars: IPostVariables read Get_Vars;
    property RapidType: AcamPostRapidType read Get_RapidType;
    property UserVariable[const Name: WideString]: OleVariant read Get_UserVariable write Set_UserVariable;
    property DrillRapidAtRPlane: WordBool read Get_DrillRapidAtRPlane;
    property DrillType: AcamPostDrillType read Get_DrillType;
    property ArrayVars: IPostArrayVariables read Get_ArrayVars;
    property WorkPlane: IWorkPlane read Get_WorkPlane;
    property Path: IPath read Get_Path;
    property Element: IElement read Get_Element;
    property Drawing: IDrawing read Get_Drawing;
    property MoveType: AcamPostMoveType read Get_MoveType;
    property LatheCycleType: AcamPostLatheCycleType read Get_LatheCycleType;
    property IsListing: WordBool read Get_IsListing;
    property OutputFileName: WideString read Get_OutputFileName;
    property PostError: Integer read Get_PostError;
    property CutHoleType: AcamCutHolesType read Get_CutHoleType;
    property Simulation: IPostSimulation read Get_Simulation;
    property NCVerification: AcamNCVerification read Get_NCVerification;
  end;

// *********************************************************************//
// DispIntf:  IPostDataDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {D78DBB1C-8A79-4937-817E-C460669C73DC}
// *********************************************************************//
  IPostDataDisp = dispinterface
    ['{D78DBB1C-8A79-4937-817E-C460669C73DC}']
    property FeedType: AcamPostFeedType readonly dispid 1;
    procedure Post(const Str: WideString); dispid 2;
    procedure PostQuick(const Str: WideString); dispid 3;
    property Tool: IMillTool readonly dispid 4;
    property Vars: IPostVariables readonly dispid 5;
    property RapidType: AcamPostRapidType readonly dispid 6;
    property UserVariable[const Name: WideString]: OleVariant dispid 7;
    procedure AskUserVariable(const Name: WideString); dispid 8;
    property DrillRapidAtRPlane: WordBool readonly dispid 9;
    property DrillType: AcamPostDrillType readonly dispid 10;
    property ArrayVars: IPostArrayVariables readonly dispid 11;
    procedure ModalOn(const Items: WideString); dispid 12;
    procedure ModalOff(const Items: WideString); dispid 13;
    function Format(Value: Double): WideString; dispid 14;
    function Evaluate(const Expression: WideString): Double; dispid 15;
    property WorkPlane: IWorkPlane readonly dispid 16;
    property Path: IPath readonly dispid 17;
    property Element: IElement readonly dispid 18;
    property Drawing: IDrawing readonly dispid 19;
    property MoveType: AcamPostMoveType readonly dispid 20;
    property LatheCycleType: AcamPostLatheCycleType readonly dispid 21;
    property IsListing: WordBool readonly dispid 22;
    property OutputFileName: WideString readonly dispid 23;
    property PostError: Integer readonly dispid 24;
    property CutHoleType: AcamCutHolesType readonly dispid 25;
    function Format2(Value: Double; const Format: IPostFormat): WideString; dispid 26;
    function CreateFormat: IPostFormat; dispid 27;
    property Simulation: IPostSimulation readonly dispid 28;
    property NCVerification: AcamNCVerification readonly dispid 29;
  end;

// *********************************************************************//
// Interface: IPostVariables
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {B9136A81-3663-4A7D-B7BC-C8D6D88AD3E4}
// *********************************************************************//
  IPostVariables = interface(IDispatch)
    ['{B9136A81-3663-4A7D-B7BC-C8D6D88AD3E4}']
    function Get_AX: Double; safecall;
    function Get_AY: Double; safecall;
    function Get_AZ: Double; safecall;
    function Get_IX: Double; safecall;
    function Get_IY: Double; safecall;
    function Get_IZ: Double; safecall;
    function Get_AI: Double; safecall;
    function Get_AJ: Double; safecall;
    function Get_AK: Double; safecall;
    function Get_II: Double; safecall;
    function Get_IJ: Double; safecall;
    function Get_IK: Double; safecall;
    function Get_R: Double; safecall;
    function Get_F: Double; safecall;
    function Get_S: Double; safecall;
    function Get_T: Double; safecall;
    function Get_N: Double; safecall;
    function Get_SN: Double; safecall;
    function Get_CX: Double; safecall;
    function Get_CY: Double; safecall;
    function Get_CZ: Double; safecall;
    function Get_OX: Double; safecall;
    function Get_OY: Double; safecall;
    function Get_OZ: Double; safecall;
    function Get_ZS: Double; safecall;
    function Get_ZR: Double; safecall;
    function Get_ZM: Double; safecall;
    function Get_ZB: Double; safecall;
    function Get_ZP: Double; safecall;
    function Get_HD: Double; safecall;
    function Get_DW: Double; safecall;
    function Get_TR: Double; safecall;
    function Get_TD: Double; safecall;
    function Get_THP: Double; safecall;
    function Get_MS: Double; safecall;
    function Get_AR: Double; safecall;
    function Get_HN: Double; safecall;
    function Get_FF: Double; safecall;
    function Get_LF: Double; safecall;
    function Get_MC: Double; safecall;
    function Get_NT: Double; safecall;
    function Get_GX: Double; safecall;
    function Get_GY: Double; safecall;
    function Get_OFF: Double; safecall;
    function Get_EU: Double; safecall;
    function Get_EV: Double; safecall;
    function Get_EK: Double; safecall;
    function Get_EL: Double; safecall;
    function Get_EZP: Double; safecall;
    function Get_EZA: Double; safecall;
    function Get_ETA: Double; safecall;
    function Get_In_: Double; safecall;
    function Get_Out: Double; safecall;
    function Get_SUB: Double; safecall;
    function Get_RBS: Double; safecall;
    function Get_PTC: Double; safecall;
    function Get_RTR: Double; safecall;
    function Get_TIM: Double; safecall;
    function Get_WLX: Double; safecall;
    function Get_WLY: Double; safecall;
    function Get_WLZ: Double; safecall;
    function Get_WHX: Double; safecall;
    function Get_WHY: Double; safecall;
    function Get_WHZ: Double; safecall;
    function Get_TAX: Double; safecall;
    function Get_TAY: Double; safecall;
    function Get_TAZ: Double; safecall;
    function Get_SNX: Double; safecall;
    function Get_SNY: Double; safecall;
    function Get_SNZ: Double; safecall;
    function Get_TCX: Double; safecall;
    function Get_TCY: Double; safecall;
    function Get_TCZ: Double; safecall;
    function Get_TCF: Double; safecall;
    function Get_AIA: Double; safecall;
    function Get_ATI: Double; safecall;
    function Get_NHT: Double; safecall;
    function Get_ASA: Double; safecall;
    function Get_NHX: Double; safecall;
    function Get_NHY: Double; safecall;
    function Get_TL: Double; safecall;
    function Get_TCR: Double; safecall;
    function Get_TT: Double; safecall;
    function Get_TCA: Double; safecall;
    function Get_TOX: Double; safecall;
    function Get_TOZ: Double; safecall;
    function Get_AC: Double; safecall;
    function Get_IC: Double; safecall;
    function Get_SHN: Double; safecall;
    function Get_NSH: Double; safecall;
    function Get_NX: Double; safecall;
    function Get_NY: Double; safecall;
    function Get_NZ: Double; safecall;
    function Get_SHX: Double; safecall;
    function Get_SHY: Double; safecall;
    function Get_SHZ: Double; safecall;
    function Get_WAX: Double; safecall;
    function Get_WAY: Double; safecall;
    function Get_WIM: Double; safecall;
    function Get_RAX: Double; safecall;
    function Get_RAY: Double; safecall;
    function Get_NCL: Double; safecall;
    function Get_CWP: Double; safecall;
    function Get_DDP: Double; safecall;
    function Get_AA: Double; safecall;
    function Get_AB: Double; safecall;
    function Get_IA: Double; safecall;
    function Get_IB: Double; safecall;
    function Get_CA: Double; safecall;
    function Get_CB: Double; safecall;
    function Get_CC: Double; safecall;
    function Get_PAR: Double; safecall;
    function Get_PIR: Double; safecall;
    function Get_PCR: Double; safecall;
    function Get_AD: Double; safecall;
    function Get_Id: Double; safecall;
    function Get_CD: Double; safecall;
    function Get_ND: Double; safecall;
    function Get_OFS: Double; safecall;
    function Get_FTC: Double; safecall;
    function Get_TTC: Double; safecall;
    function Get_OPT: Double; safecall;
    function Get_WAA: Double; safecall;
    function Get_WAB: Double; safecall;
    function Get_WAC: Double; safecall;
    function Get_WOX: Double; safecall;
    function Get_WOY: Double; safecall;
    function Get_PAC: Double; safecall;
    function Get_COX: Double; safecall;
    function Get_COY: Double; safecall;
    function Get_NCT: Double; safecall;
    function Get_NTS: Double; safecall;
    function Get_VOM: Double; safecall;
    function Get_VMR: Double; safecall;
    function Get_LP: Double; safecall;
    function Get_OPN: Double; safecall;
    function Get_GLX: Double; safecall;
    function Get_GLY: Double; safecall;
    function Get_GLZ: Double; safecall;
    function Get_LGX: Double; safecall;
    function Get_LGY: Double; safecall;
    function Get_LGZ: Double; safecall;
    function Get_LDX: Double; safecall;
    function Get_LDY: Double; safecall;
    function Get_LDZ: Double; safecall;
    function Get_LXW: Double; safecall;
    function Get_LYW: Double; safecall;
    function Get_LZW: Double; safecall;
    function Get_HXW: Double; safecall;
    function Get_HYW: Double; safecall;
    function Get_HZW: Double; safecall;
    function Get_WDC: Double; safecall;
    function Get_TAB: Double; safecall;
    function Get_TFB: Double; safecall;
    function Get_AGQ: Double; safecall;
    function Get_AGR: Double; safecall;
    function Get_AGC: Double; safecall;
    function Get_WVF: Double; safecall;
    function Get_FD: Double; safecall;
    function Get_FC: Double; safecall;
    function Get_WTA: Double; safecall;
    function Get_WTB: Double; safecall;
    function Get_WTC: Double; safecall;
    function Get_TNV: Double; safecall;
    function Get_CII: Double; safecall;
    function Get_LRB: Double; safecall;
    function Get_FRA: Double; safecall;
    function Get_FFP: Double; safecall;
    function Get_LFP: Double; safecall;
    function Get_CA1: Double; safecall;
    function Get_CA2: Double; safecall;
    function Get_DA1: Double; safecall;
    function Get_DA2: Double; safecall;
    function Get_STD: Double; safecall;
    function Get_STF: Double; safecall;
    function Get_CYC: Double; safecall;
    function Get_L_R: Double; safecall;
    function Get_I_O: Double; safecall;
    function Get_THD: Double; safecall;
    function Get_THF: Double; safecall;
    function Get_THR: Double; safecall;
    function Get_THA: Double; safecall;
    function Get_PKD: Double; safecall;
    function Get_SPD: Double; safecall;
    function Get_SPZ: Double; safecall;
    function Get_EPD: Double; safecall;
    function Get_EPZ: Double; safecall;
    function Get_GRW: Double; safecall;
    function Get_GRL: Double; safecall;
    function Get_GRR: Double; safecall;
    function Get_GRB: Double; safecall;
    function Get_GRT: Double; safecall;
    function Get_GTW: Double; safecall;
    function Get_STK: Double; safecall;
    function Get_SPR: Double; safecall;
    function Get_SYN: Double; safecall;
    function Get_FLR: Double; safecall;
    function Get_SLT: Double; safecall;
    function Get_STP: Double; safecall;
    function Get_OVL: Double; safecall;
    function Get_NMT: Double; safecall;
    function Get_GEN: Double; safecall;
    function Get_CTN: Double; safecall;
    function Get_SIM: Double; safecall;
    function Get_TNC: Double; safecall;
    function Get_BDC: Double; safecall;
    function Get_ATL: Double; safecall;
    function Get_TW: Double; safecall;
    function Get_TSP: Double; safecall;
    function Get_TBC: Double; safecall;
    function Get_MOT: AcamProcessType; safecall;
    function Get_NOC: Double; safecall;
    function Get_TCT: Double; safecall;
    function Get_TFD: Double; safecall;
    function Get_WPO: Double; safecall;
    function Get_NWP: Double; safecall;
    function Get_WAQ: Double; safecall;
    function Get_WAR: Double; safecall;
    function Get_CPF: Double; safecall;
    function Get_CPX: Double; safecall;
    function Get_CPY: Double; safecall;
    function Get_CPZ: Double; safecall;
    function Get_XAX: Double; safecall;
    function Get_XAY: Double; safecall;
    function Get_XAZ: Double; safecall;
    function Get_YAX: Double; safecall;
    function Get_YAY: Double; safecall;
    function Get_YAZ: Double; safecall;
    function Get_ZAX: Double; safecall;
    function Get_ZAY: Double; safecall;
    function Get_ZAZ: Double; safecall;
    function Get_TWA: Double; safecall;
    function Get_TWZ: Double; safecall;
    function Get_TIA: Double; safecall;
    function Get_TIZ: Double; safecall;
    function Get_TWX: Double; safecall;
    function Get_TIX: Double; safecall;
    function Get_TWY: Double; safecall;
    function Get_GAX: Double; safecall;
    function Get_GAY: Double; safecall;
    function Get_GAZ: Double; safecall;
    function Get_GIX: Double; safecall;
    function Get_GIY: Double; safecall;
    function Get_GIZ: Double; safecall;
    function Get_GCX: Double; safecall;
    function Get_GCY: Double; safecall;
    function Get_GCZ: Double; safecall;
    function Get_GAI: Double; safecall;
    function Get_GAJ: Double; safecall;
    function Get_GAK: Double; safecall;
    function Get_GII: Double; safecall;
    function Get_GIJ: Double; safecall;
    function Get_GIK: Double; safecall;
    function Get_GMX: Double; safecall;
    function Get_GMY: Double; safecall;
    function Get_GMZ: Double; safecall;
    function Get_YZA: Double; safecall;
    function Get_ZXA: Double; safecall;
    function Get_XYA: Double; safecall;
    function Get_TC: WideString; safecall;
    function Get_ROT: WideString; safecall;
    function Get_RT: WideString; safecall;
    function Get_RRT: WideString; safecall;
    function Get_CS: WideString; safecall;
    function Get_FP: WideString; safecall;
    function Get_DAT: WideString; safecall;
    function Get_FNM: WideString; safecall;
    function Get_PNM: WideString; safecall;
    function Get_FNE: WideString; safecall;
    function Get_TPN: WideString; safecall;
    function Get_TNM: WideString; safecall;
    function Get_TNT: WideString; safecall;
    function Get_MNM: WideString; safecall;
    function Get_OPD: WideString; safecall;
    function Get_CLT: WideString; safecall;
    function Get_LNS: WideString; safecall;
    function Get_LNE: WideString; safecall;
    function Get_WPN: WideString; safecall;
    function Get_TIY: Double; safecall;
    function Get_SSZ: Double; safecall;
    function Get_TAD: Double; safecall;
    function Get_TLI: Double; safecall;
    function Get_TLO: Double; safecall;
    function Get_TLH: Double; safecall;
    function Get_TFP: Double; safecall;
    function Get_LYA: Double; safecall;
    function Get_CLN: WideString; safecall;
    function Get_MCN: Double; safecall;
    function Get_CCX: Double; safecall;
    function Get_CCY: Double; safecall;
    function Get_CAX: Double; safecall;
    function Get_CAY: Double; safecall;
    function Get_CIX: Double; safecall;
    function Get_CIY: Double; safecall;
    function Get_CRN: Double; safecall;
    function Get_CLA: Double; safecall;
    function Get_CCZ: Double; safecall;
    function Get_CAZ: Double; safecall;
    function Get_CIZ: Double; safecall;
    function Get_OSN: Double; safecall;
    function Get_OPG: Double; safecall;
    function Get_SNM: WideString; safecall;
    function Get_OOT: Double; safecall;
    function Get_Tap: Double; safecall;
    function Get_TRP: Double; safecall;
    function Get_USZ: Double; safecall;
    function Get_USX: Double; safecall;
    function Get_RSZ: Double; safecall;
    function Get_RSX: Double; safecall;
    function Get_RBO: Double; safecall;
    function Get_TZC: Double; safecall;
    function Get_TXC: Double; safecall;
    function Get_XTX: Double; safecall;
    function Get_XTY: Double; safecall;
    function Get_XTZ: Double; safecall;
    function Get_YTX: Double; safecall;
    function Get_YTY: Double; safecall;
    function Get_YTZ: Double; safecall;
    function Get_ZTX: Double; safecall;
    function Get_ZTY: Double; safecall;
    function Get_ZTZ: Double; safecall;
    function Get_FTX: Double; safecall;
    function Get_FTY: Double; safecall;
    function Get_FTZ: Double; safecall;
    function Get_ZPD: Double; safecall;
    function Get_ZPM: Double; safecall;
    function Get_FRD: Double; safecall;
    function Get_BFP: Double; safecall;
    function Get_TZP: Double; safecall;
    function Get_RRF: Double; safecall;
    function Get_FRR: Double; safecall;
    function Get_SSB: Double; safecall;
    function Get_TDA: Double; safecall;
    function Get_TSA: Double; safecall;
    function Get_CHM: Double; safecall;
    function Get_PRD: Double; safecall;
    function Get_SCD: Double; safecall;
    function Get_SCR: Double; safecall;
    function Get_SCA: Double; safecall;
    function Get_SHP: Double; safecall;
    function Get_CDF: Double; safecall;
    function Get_CDL: Double; safecall;
    function Get_BDR: Double; safecall;
    function Get_MNA: WideString; safecall;
    function Get_NMM: Double; safecall;
    function Get_MMN: Double; safecall;
    function Get_MCX: Double; safecall;
    function Get_MCY: Double; safecall;
    function Get_MCZ: Double; safecall;
    function Get_MMX: Double; safecall;
    function Get_MMY: Double; safecall;
    function Get_MMZ: Double; safecall;
    function Get_MIX: Double; safecall;
    function Get_MIY: Double; safecall;
    function Get_MIZ: Double; safecall;
    function Get_MRN: Double; safecall;
    function Get_MMF: Double; safecall;
    function Get_SHM: Double; safecall;
    function Get_SUA: Double; safecall;
    function Get_SUL: Double; safecall;
    function Get_SUN: Integer; safecall;
    function Get_SEL: Integer; safecall;
    function Get_SLX: Double; safecall;
    function Get_SLY: Double; safecall;
    function Get_SLZ: Double; safecall;
    function Get_SGX: Double; safecall;
    function Get_SGY: Double; safecall;
    function Get_SGZ: Double; safecall;
    function Get_WRZ: Double; safecall;
    property AX: Double read Get_AX;
    property AY: Double read Get_AY;
    property AZ: Double read Get_AZ;
    property IX: Double read Get_IX;
    property IY: Double read Get_IY;
    property IZ: Double read Get_IZ;
    property AI: Double read Get_AI;
    property AJ: Double read Get_AJ;
    property AK: Double read Get_AK;
    property II: Double read Get_II;
    property IJ: Double read Get_IJ;
    property IK: Double read Get_IK;
    property R: Double read Get_R;
    property F: Double read Get_F;
    property S: Double read Get_S;
    property T: Double read Get_T;
    property N: Double read Get_N;
    property SN: Double read Get_SN;
    property CX: Double read Get_CX;
    property CY: Double read Get_CY;
    property CZ: Double read Get_CZ;
    property OX: Double read Get_OX;
    property OY: Double read Get_OY;
    property OZ: Double read Get_OZ;
    property ZS: Double read Get_ZS;
    property ZR: Double read Get_ZR;
    property ZM: Double read Get_ZM;
    property ZB: Double read Get_ZB;
    property ZP: Double read Get_ZP;
    property HD: Double read Get_HD;
    property DW: Double read Get_DW;
    property TR: Double read Get_TR;
    property TD: Double read Get_TD;
    property THP: Double read Get_THP;
    property MS: Double read Get_MS;
    property AR: Double read Get_AR;
    property HN: Double read Get_HN;
    property FF: Double read Get_FF;
    property LF: Double read Get_LF;
    property MC: Double read Get_MC;
    property NT: Double read Get_NT;
    property GX: Double read Get_GX;
    property GY: Double read Get_GY;
    property OFF: Double read Get_OFF;
    property EU: Double read Get_EU;
    property EV: Double read Get_EV;
    property EK: Double read Get_EK;
    property EL: Double read Get_EL;
    property EZP: Double read Get_EZP;
    property EZA: Double read Get_EZA;
    property ETA: Double read Get_ETA;
    property In_: Double read Get_In_;
    property Out: Double read Get_Out;
    property SUB: Double read Get_SUB;
    property RBS: Double read Get_RBS;
    property PTC: Double read Get_PTC;
    property RTR: Double read Get_RTR;
    property TIM: Double read Get_TIM;
    property WLX: Double read Get_WLX;
    property WLY: Double read Get_WLY;
    property WLZ: Double read Get_WLZ;
    property WHX: Double read Get_WHX;
    property WHY: Double read Get_WHY;
    property WHZ: Double read Get_WHZ;
    property TAX: Double read Get_TAX;
    property TAY: Double read Get_TAY;
    property TAZ: Double read Get_TAZ;
    property SNX: Double read Get_SNX;
    property SNY: Double read Get_SNY;
    property SNZ: Double read Get_SNZ;
    property TCX: Double read Get_TCX;
    property TCY: Double read Get_TCY;
    property TCZ: Double read Get_TCZ;
    property TCF: Double read Get_TCF;
    property AIA: Double read Get_AIA;
    property ATI: Double read Get_ATI;
    property NHT: Double read Get_NHT;
    property ASA: Double read Get_ASA;
    property NHX: Double read Get_NHX;
    property NHY: Double read Get_NHY;
    property TL: Double read Get_TL;
    property TCR: Double read Get_TCR;
    property TT: Double read Get_TT;
    property TCA: Double read Get_TCA;
    property TOX: Double read Get_TOX;
    property TOZ: Double read Get_TOZ;
    property AC: Double read Get_AC;
    property IC: Double read Get_IC;
    property SHN: Double read Get_SHN;
    property NSH: Double read Get_NSH;
    property NX: Double read Get_NX;
    property NY: Double read Get_NY;
    property NZ: Double read Get_NZ;
    property SHX: Double read Get_SHX;
    property SHY: Double read Get_SHY;
    property SHZ: Double read Get_SHZ;
    property WAX: Double read Get_WAX;
    property WAY: Double read Get_WAY;
    property WIM: Double read Get_WIM;
    property RAX: Double read Get_RAX;
    property RAY: Double read Get_RAY;
    property NCL: Double read Get_NCL;
    property CWP: Double read Get_CWP;
    property DDP: Double read Get_DDP;
    property AA: Double read Get_AA;
    property AB: Double read Get_AB;
    property IA: Double read Get_IA;
    property IB: Double read Get_IB;
    property CA: Double read Get_CA;
    property CB: Double read Get_CB;
    property CC: Double read Get_CC;
    property PAR: Double read Get_PAR;
    property PIR: Double read Get_PIR;
    property PCR: Double read Get_PCR;
    property AD: Double read Get_AD;
    property Id: Double read Get_Id;
    property CD: Double read Get_CD;
    property ND: Double read Get_ND;
    property OFS: Double read Get_OFS;
    property FTC: Double read Get_FTC;
    property TTC: Double read Get_TTC;
    property OPT: Double read Get_OPT;
    property WAA: Double read Get_WAA;
    property WAB: Double read Get_WAB;
    property WAC: Double read Get_WAC;
    property WOX: Double read Get_WOX;
    property WOY: Double read Get_WOY;
    property PAC: Double read Get_PAC;
    property COX: Double read Get_COX;
    property COY: Double read Get_COY;
    property NCT: Double read Get_NCT;
    property NTS: Double read Get_NTS;
    property VOM: Double read Get_VOM;
    property VMR: Double read Get_VMR;
    property LP: Double read Get_LP;
    property OPN: Double read Get_OPN;
    property GLX: Double read Get_GLX;
    property GLY: Double read Get_GLY;
    property GLZ: Double read Get_GLZ;
    property LGX: Double read Get_LGX;
    property LGY: Double read Get_LGY;
    property LGZ: Double read Get_LGZ;
    property LDX: Double read Get_LDX;
    property LDY: Double read Get_LDY;
    property LDZ: Double read Get_LDZ;
    property LXW: Double read Get_LXW;
    property LYW: Double read Get_LYW;
    property LZW: Double read Get_LZW;
    property HXW: Double read Get_HXW;
    property HYW: Double read Get_HYW;
    property HZW: Double read Get_HZW;
    property WDC: Double read Get_WDC;
    property TAB: Double read Get_TAB;
    property TFB: Double read Get_TFB;
    property AGQ: Double read Get_AGQ;
    property AGR: Double read Get_AGR;
    property AGC: Double read Get_AGC;
    property WVF: Double read Get_WVF;
    property FD: Double read Get_FD;
    property FC: Double read Get_FC;
    property WTA: Double read Get_WTA;
    property WTB: Double read Get_WTB;
    property WTC: Double read Get_WTC;
    property TNV: Double read Get_TNV;
    property CII: Double read Get_CII;
    property LRB: Double read Get_LRB;
    property FRA: Double read Get_FRA;
    property FFP: Double read Get_FFP;
    property LFP: Double read Get_LFP;
    property CA1: Double read Get_CA1;
    property CA2: Double read Get_CA2;
    property DA1: Double read Get_DA1;
    property DA2: Double read Get_DA2;
    property STD: Double read Get_STD;
    property STF: Double read Get_STF;
    property CYC: Double read Get_CYC;
    property L_R: Double read Get_L_R;
    property I_O: Double read Get_I_O;
    property THD: Double read Get_THD;
    property THF: Double read Get_THF;
    property THR: Double read Get_THR;
    property THA: Double read Get_THA;
    property PKD: Double read Get_PKD;
    property SPD: Double read Get_SPD;
    property SPZ: Double read Get_SPZ;
    property EPD: Double read Get_EPD;
    property EPZ: Double read Get_EPZ;
    property GRW: Double read Get_GRW;
    property GRL: Double read Get_GRL;
    property GRR: Double read Get_GRR;
    property GRB: Double read Get_GRB;
    property GRT: Double read Get_GRT;
    property GTW: Double read Get_GTW;
    property STK: Double read Get_STK;
    property SPR: Double read Get_SPR;
    property SYN: Double read Get_SYN;
    property FLR: Double read Get_FLR;
    property SLT: Double read Get_SLT;
    property STP: Double read Get_STP;
    property OVL: Double read Get_OVL;
    property NMT: Double read Get_NMT;
    property GEN: Double read Get_GEN;
    property CTN: Double read Get_CTN;
    property SIM: Double read Get_SIM;
    property TNC: Double read Get_TNC;
    property BDC: Double read Get_BDC;
    property ATL: Double read Get_ATL;
    property TW: Double read Get_TW;
    property TSP: Double read Get_TSP;
    property TBC: Double read Get_TBC;
    property MOT: AcamProcessType read Get_MOT;
    property NOC: Double read Get_NOC;
    property TCT: Double read Get_TCT;
    property TFD: Double read Get_TFD;
    property WPO: Double read Get_WPO;
    property NWP: Double read Get_NWP;
    property WAQ: Double read Get_WAQ;
    property WAR: Double read Get_WAR;
    property CPF: Double read Get_CPF;
    property CPX: Double read Get_CPX;
    property CPY: Double read Get_CPY;
    property CPZ: Double read Get_CPZ;
    property XAX: Double read Get_XAX;
    property XAY: Double read Get_XAY;
    property XAZ: Double read Get_XAZ;
    property YAX: Double read Get_YAX;
    property YAY: Double read Get_YAY;
    property YAZ: Double read Get_YAZ;
    property ZAX: Double read Get_ZAX;
    property ZAY: Double read Get_ZAY;
    property ZAZ: Double read Get_ZAZ;
    property TWA: Double read Get_TWA;
    property TWZ: Double read Get_TWZ;
    property TIA: Double read Get_TIA;
    property TIZ: Double read Get_TIZ;
    property TWX: Double read Get_TWX;
    property TIX: Double read Get_TIX;
    property TWY: Double read Get_TWY;
    property GAX: Double read Get_GAX;
    property GAY: Double read Get_GAY;
    property GAZ: Double read Get_GAZ;
    property GIX: Double read Get_GIX;
    property GIY: Double read Get_GIY;
    property GIZ: Double read Get_GIZ;
    property GCX: Double read Get_GCX;
    property GCY: Double read Get_GCY;
    property GCZ: Double read Get_GCZ;
    property GAI: Double read Get_GAI;
    property GAJ: Double read Get_GAJ;
    property GAK: Double read Get_GAK;
    property GII: Double read Get_GII;
    property GIJ: Double read Get_GIJ;
    property GIK: Double read Get_GIK;
    property GMX: Double read Get_GMX;
    property GMY: Double read Get_GMY;
    property GMZ: Double read Get_GMZ;
    property YZA: Double read Get_YZA;
    property ZXA: Double read Get_ZXA;
    property XYA: Double read Get_XYA;
    property TC: WideString read Get_TC;
    property ROT: WideString read Get_ROT;
    property RT: WideString read Get_RT;
    property RRT: WideString read Get_RRT;
    property CS: WideString read Get_CS;
    property FP: WideString read Get_FP;
    property DAT: WideString read Get_DAT;
    property FNM: WideString read Get_FNM;
    property PNM: WideString read Get_PNM;
    property FNE: WideString read Get_FNE;
    property TPN: WideString read Get_TPN;
    property TNM: WideString read Get_TNM;
    property TNT: WideString read Get_TNT;
    property MNM: WideString read Get_MNM;
    property OPD: WideString read Get_OPD;
    property CLT: WideString read Get_CLT;
    property LNS: WideString read Get_LNS;
    property LNE: WideString read Get_LNE;
    property WPN: WideString read Get_WPN;
    property TIY: Double read Get_TIY;
    property SSZ: Double read Get_SSZ;
    property TAD: Double read Get_TAD;
    property TLI: Double read Get_TLI;
    property TLO: Double read Get_TLO;
    property TLH: Double read Get_TLH;
    property TFP: Double read Get_TFP;
    property LYA: Double read Get_LYA;
    property CLN: WideString read Get_CLN;
    property MCN: Double read Get_MCN;
    property CCX: Double read Get_CCX;
    property CCY: Double read Get_CCY;
    property CAX: Double read Get_CAX;
    property CAY: Double read Get_CAY;
    property CIX: Double read Get_CIX;
    property CIY: Double read Get_CIY;
    property CRN: Double read Get_CRN;
    property CLA: Double read Get_CLA;
    property CCZ: Double read Get_CCZ;
    property CAZ: Double read Get_CAZ;
    property CIZ: Double read Get_CIZ;
    property OSN: Double read Get_OSN;
    property OPG: Double read Get_OPG;
    property SNM: WideString read Get_SNM;
    property OOT: Double read Get_OOT;
    property Tap: Double read Get_Tap;
    property TRP: Double read Get_TRP;
    property USZ: Double read Get_USZ;
    property USX: Double read Get_USX;
    property RSZ: Double read Get_RSZ;
    property RSX: Double read Get_RSX;
    property RBO: Double read Get_RBO;
    property TZC: Double read Get_TZC;
    property TXC: Double read Get_TXC;
    property XTX: Double read Get_XTX;
    property XTY: Double read Get_XTY;
    property XTZ: Double read Get_XTZ;
    property YTX: Double read Get_YTX;
    property YTY: Double read Get_YTY;
    property YTZ: Double read Get_YTZ;
    property ZTX: Double read Get_ZTX;
    property ZTY: Double read Get_ZTY;
    property ZTZ: Double read Get_ZTZ;
    property FTX: Double read Get_FTX;
    property FTY: Double read Get_FTY;
    property FTZ: Double read Get_FTZ;
    property ZPD: Double read Get_ZPD;
    property ZPM: Double read Get_ZPM;
    property FRD: Double read Get_FRD;
    property BFP: Double read Get_BFP;
    property TZP: Double read Get_TZP;
    property RRF: Double read Get_RRF;
    property FRR: Double read Get_FRR;
    property SSB: Double read Get_SSB;
    property TDA: Double read Get_TDA;
    property TSA: Double read Get_TSA;
    property CHM: Double read Get_CHM;
    property PRD: Double read Get_PRD;
    property SCD: Double read Get_SCD;
    property SCR: Double read Get_SCR;
    property SCA: Double read Get_SCA;
    property SHP: Double read Get_SHP;
    property CDF: Double read Get_CDF;
    property CDL: Double read Get_CDL;
    property BDR: Double read Get_BDR;
    property MNA: WideString read Get_MNA;
    property NMM: Double read Get_NMM;
    property MMN: Double read Get_MMN;
    property MCX: Double read Get_MCX;
    property MCY: Double read Get_MCY;
    property MCZ: Double read Get_MCZ;
    property MMX: Double read Get_MMX;
    property MMY: Double read Get_MMY;
    property MMZ: Double read Get_MMZ;
    property MIX: Double read Get_MIX;
    property MIY: Double read Get_MIY;
    property MIZ: Double read Get_MIZ;
    property MRN: Double read Get_MRN;
    property MMF: Double read Get_MMF;
    property SHM: Double read Get_SHM;
    property SUA: Double read Get_SUA;
    property SUL: Double read Get_SUL;
    property SUN: Integer read Get_SUN;
    property SEL: Integer read Get_SEL;
    property SLX: Double read Get_SLX;
    property SLY: Double read Get_SLY;
    property SLZ: Double read Get_SLZ;
    property SGX: Double read Get_SGX;
    property SGY: Double read Get_SGY;
    property SGZ: Double read Get_SGZ;
    property WRZ: Double read Get_WRZ;
  end;

// *********************************************************************//
// DispIntf:  IPostVariablesDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {B9136A81-3663-4A7D-B7BC-C8D6D88AD3E4}
// *********************************************************************//
  IPostVariablesDisp = dispinterface
    ['{B9136A81-3663-4A7D-B7BC-C8D6D88AD3E4}']
    property AX: Double readonly dispid 1;
    property AY: Double readonly dispid 2;
    property AZ: Double readonly dispid 3;
    property IX: Double readonly dispid 4;
    property IY: Double readonly dispid 5;
    property IZ: Double readonly dispid 6;
    property AI: Double readonly dispid 7;
    property AJ: Double readonly dispid 8;
    property AK: Double readonly dispid 9;
    property II: Double readonly dispid 10;
    property IJ: Double readonly dispid 11;
    property IK: Double readonly dispid 12;
    property R: Double readonly dispid 13;
    property F: Double readonly dispid 14;
    property S: Double readonly dispid 15;
    property T: Double readonly dispid 16;
    property N: Double readonly dispid 17;
    property SN: Double readonly dispid 18;
    property CX: Double readonly dispid 19;
    property CY: Double readonly dispid 20;
    property CZ: Double readonly dispid 21;
    property OX: Double readonly dispid 22;
    property OY: Double readonly dispid 23;
    property OZ: Double readonly dispid 24;
    property ZS: Double readonly dispid 25;
    property ZR: Double readonly dispid 26;
    property ZM: Double readonly dispid 27;
    property ZB: Double readonly dispid 28;
    property ZP: Double readonly dispid 29;
    property HD: Double readonly dispid 30;
    property DW: Double readonly dispid 31;
    property TR: Double readonly dispid 32;
    property TD: Double readonly dispid 33;
    property THP: Double readonly dispid 34;
    property MS: Double readonly dispid 35;
    property AR: Double readonly dispid 36;
    property HN: Double readonly dispid 37;
    property FF: Double readonly dispid 38;
    property LF: Double readonly dispid 39;
    property MC: Double readonly dispid 40;
    property NT: Double readonly dispid 41;
    property GX: Double readonly dispid 42;
    property GY: Double readonly dispid 43;
    property OFF: Double readonly dispid 44;
    property EU: Double readonly dispid 45;
    property EV: Double readonly dispid 46;
    property EK: Double readonly dispid 47;
    property EL: Double readonly dispid 48;
    property EZP: Double readonly dispid 49;
    property EZA: Double readonly dispid 50;
    property ETA: Double readonly dispid 51;
    property In_: Double readonly dispid 52;
    property Out: Double readonly dispid 53;
    property SUB: Double readonly dispid 54;
    property RBS: Double readonly dispid 55;
    property PTC: Double readonly dispid 56;
    property RTR: Double readonly dispid 57;
    property TIM: Double readonly dispid 58;
    property WLX: Double readonly dispid 59;
    property WLY: Double readonly dispid 60;
    property WLZ: Double readonly dispid 61;
    property WHX: Double readonly dispid 62;
    property WHY: Double readonly dispid 63;
    property WHZ: Double readonly dispid 64;
    property TAX: Double readonly dispid 65;
    property TAY: Double readonly dispid 66;
    property TAZ: Double readonly dispid 67;
    property SNX: Double readonly dispid 68;
    property SNY: Double readonly dispid 69;
    property SNZ: Double readonly dispid 70;
    property TCX: Double readonly dispid 71;
    property TCY: Double readonly dispid 72;
    property TCZ: Double readonly dispid 73;
    property TCF: Double readonly dispid 74;
    property AIA: Double readonly dispid 75;
    property ATI: Double readonly dispid 76;
    property NHT: Double readonly dispid 77;
    property ASA: Double readonly dispid 78;
    property NHX: Double readonly dispid 79;
    property NHY: Double readonly dispid 80;
    property TL: Double readonly dispid 81;
    property TCR: Double readonly dispid 82;
    property TT: Double readonly dispid 83;
    property TCA: Double readonly dispid 84;
    property TOX: Double readonly dispid 85;
    property TOZ: Double readonly dispid 86;
    property AC: Double readonly dispid 87;
    property IC: Double readonly dispid 88;
    property SHN: Double readonly dispid 89;
    property NSH: Double readonly dispid 90;
    property NX: Double readonly dispid 91;
    property NY: Double readonly dispid 92;
    property NZ: Double readonly dispid 93;
    property SHX: Double readonly dispid 94;
    property SHY: Double readonly dispid 95;
    property SHZ: Double readonly dispid 96;
    property WAX: Double readonly dispid 97;
    property WAY: Double readonly dispid 98;
    property WIM: Double readonly dispid 99;
    property RAX: Double readonly dispid 100;
    property RAY: Double readonly dispid 101;
    property NCL: Double readonly dispid 102;
    property CWP: Double readonly dispid 103;
    property DDP: Double readonly dispid 104;
    property AA: Double readonly dispid 105;
    property AB: Double readonly dispid 106;
    property IA: Double readonly dispid 107;
    property IB: Double readonly dispid 108;
    property CA: Double readonly dispid 109;
    property CB: Double readonly dispid 110;
    property CC: Double readonly dispid 111;
    property PAR: Double readonly dispid 112;
    property PIR: Double readonly dispid 113;
    property PCR: Double readonly dispid 114;
    property AD: Double readonly dispid 115;
    property Id: Double readonly dispid 116;
    property CD: Double readonly dispid 117;
    property ND: Double readonly dispid 118;
    property OFS: Double readonly dispid 119;
    property FTC: Double readonly dispid 120;
    property TTC: Double readonly dispid 121;
    property OPT: Double readonly dispid 122;
    property WAA: Double readonly dispid 123;
    property WAB: Double readonly dispid 124;
    property WAC: Double readonly dispid 125;
    property WOX: Double readonly dispid 126;
    property WOY: Double readonly dispid 127;
    property PAC: Double readonly dispid 128;
    property COX: Double readonly dispid 129;
    property COY: Double readonly dispid 130;
    property NCT: Double readonly dispid 131;
    property NTS: Double readonly dispid 132;
    property VOM: Double readonly dispid 133;
    property VMR: Double readonly dispid 134;
    property LP: Double readonly dispid 135;
    property OPN: Double readonly dispid 136;
    property GLX: Double readonly dispid 137;
    property GLY: Double readonly dispid 138;
    property GLZ: Double readonly dispid 139;
    property LGX: Double readonly dispid 140;
    property LGY: Double readonly dispid 141;
    property LGZ: Double readonly dispid 142;
    property LDX: Double readonly dispid 143;
    property LDY: Double readonly dispid 144;
    property LDZ: Double readonly dispid 145;
    property LXW: Double readonly dispid 146;
    property LYW: Double readonly dispid 147;
    property LZW: Double readonly dispid 148;
    property HXW: Double readonly dispid 149;
    property HYW: Double readonly dispid 150;
    property HZW: Double readonly dispid 151;
    property WDC: Double readonly dispid 152;
    property TAB: Double readonly dispid 153;
    property TFB: Double readonly dispid 154;
    property AGQ: Double readonly dispid 155;
    property AGR: Double readonly dispid 156;
    property AGC: Double readonly dispid 157;
    property WVF: Double readonly dispid 158;
    property FD: Double readonly dispid 159;
    property FC: Double readonly dispid 160;
    property WTA: Double readonly dispid 161;
    property WTB: Double readonly dispid 162;
    property WTC: Double readonly dispid 163;
    property TNV: Double readonly dispid 164;
    property CII: Double readonly dispid 165;
    property LRB: Double readonly dispid 166;
    property FRA: Double readonly dispid 167;
    property FFP: Double readonly dispid 168;
    property LFP: Double readonly dispid 169;
    property CA1: Double readonly dispid 170;
    property CA2: Double readonly dispid 171;
    property DA1: Double readonly dispid 172;
    property DA2: Double readonly dispid 173;
    property STD: Double readonly dispid 174;
    property STF: Double readonly dispid 175;
    property CYC: Double readonly dispid 176;
    property L_R: Double readonly dispid 177;
    property I_O: Double readonly dispid 178;
    property THD: Double readonly dispid 179;
    property THF: Double readonly dispid 180;
    property THR: Double readonly dispid 181;
    property THA: Double readonly dispid 182;
    property PKD: Double readonly dispid 183;
    property SPD: Double readonly dispid 184;
    property SPZ: Double readonly dispid 185;
    property EPD: Double readonly dispid 186;
    property EPZ: Double readonly dispid 187;
    property GRW: Double readonly dispid 188;
    property GRL: Double readonly dispid 189;
    property GRR: Double readonly dispid 190;
    property GRB: Double readonly dispid 191;
    property GRT: Double readonly dispid 192;
    property GTW: Double readonly dispid 193;
    property STK: Double readonly dispid 194;
    property SPR: Double readonly dispid 195;
    property SYN: Double readonly dispid 196;
    property FLR: Double readonly dispid 197;
    property SLT: Double readonly dispid 198;
    property STP: Double readonly dispid 199;
    property OVL: Double readonly dispid 200;
    property NMT: Double readonly dispid 201;
    property GEN: Double readonly dispid 202;
    property CTN: Double readonly dispid 203;
    property SIM: Double readonly dispid 204;
    property TNC: Double readonly dispid 205;
    property BDC: Double readonly dispid 206;
    property ATL: Double readonly dispid 207;
    property TW: Double readonly dispid 208;
    property TSP: Double readonly dispid 209;
    property TBC: Double readonly dispid 210;
    property MOT: AcamProcessType readonly dispid 211;
    property NOC: Double readonly dispid 212;
    property TCT: Double readonly dispid 213;
    property TFD: Double readonly dispid 214;
    property WPO: Double readonly dispid 215;
    property NWP: Double readonly dispid 216;
    property WAQ: Double readonly dispid 217;
    property WAR: Double readonly dispid 218;
    property CPF: Double readonly dispid 219;
    property CPX: Double readonly dispid 220;
    property CPY: Double readonly dispid 221;
    property CPZ: Double readonly dispid 222;
    property XAX: Double readonly dispid 223;
    property XAY: Double readonly dispid 224;
    property XAZ: Double readonly dispid 225;
    property YAX: Double readonly dispid 226;
    property YAY: Double readonly dispid 227;
    property YAZ: Double readonly dispid 228;
    property ZAX: Double readonly dispid 229;
    property ZAY: Double readonly dispid 230;
    property ZAZ: Double readonly dispid 231;
    property TWA: Double readonly dispid 232;
    property TWZ: Double readonly dispid 233;
    property TIA: Double readonly dispid 234;
    property TIZ: Double readonly dispid 235;
    property TWX: Double readonly dispid 236;
    property TIX: Double readonly dispid 237;
    property TWY: Double readonly dispid 238;
    property GAX: Double readonly dispid 239;
    property GAY: Double readonly dispid 240;
    property GAZ: Double readonly dispid 241;
    property GIX: Double readonly dispid 242;
    property GIY: Double readonly dispid 243;
    property GIZ: Double readonly dispid 244;
    property GCX: Double readonly dispid 245;
    property GCY: Double readonly dispid 246;
    property GCZ: Double readonly dispid 247;
    property GAI: Double readonly dispid 248;
    property GAJ: Double readonly dispid 249;
    property GAK: Double readonly dispid 250;
    property GII: Double readonly dispid 251;
    property GIJ: Double readonly dispid 252;
    property GIK: Double readonly dispid 253;
    property GMX: Double readonly dispid 254;
    property GMY: Double readonly dispid 255;
    property GMZ: Double readonly dispid 256;
    property YZA: Double readonly dispid 257;
    property ZXA: Double readonly dispid 258;
    property XYA: Double readonly dispid 259;
    property TC: WideString readonly dispid 260;
    property ROT: WideString readonly dispid 261;
    property RT: WideString readonly dispid 262;
    property RRT: WideString readonly dispid 263;
    property CS: WideString readonly dispid 264;
    property FP: WideString readonly dispid 265;
    property DAT: WideString readonly dispid 266;
    property FNM: WideString readonly dispid 267;
    property PNM: WideString readonly dispid 268;
    property FNE: WideString readonly dispid 269;
    property TPN: WideString readonly dispid 270;
    property TNM: WideString readonly dispid 271;
    property TNT: WideString readonly dispid 272;
    property MNM: WideString readonly dispid 273;
    property OPD: WideString readonly dispid 274;
    property CLT: WideString readonly dispid 275;
    property LNS: WideString readonly dispid 276;
    property LNE: WideString readonly dispid 277;
    property WPN: WideString readonly dispid 278;
    property TIY: Double readonly dispid 279;
    property SSZ: Double readonly dispid 280;
    property TAD: Double readonly dispid 281;
    property TLI: Double readonly dispid 282;
    property TLO: Double readonly dispid 283;
    property TLH: Double readonly dispid 284;
    property TFP: Double readonly dispid 285;
    property LYA: Double readonly dispid 286;
    property CLN: WideString readonly dispid 287;
    property MCN: Double readonly dispid 288;
    property CCX: Double readonly dispid 289;
    property CCY: Double readonly dispid 290;
    property CAX: Double readonly dispid 291;
    property CAY: Double readonly dispid 292;
    property CIX: Double readonly dispid 293;
    property CIY: Double readonly dispid 294;
    property CRN: Double readonly dispid 295;
    property CLA: Double readonly dispid 296;
    property CCZ: Double readonly dispid 297;
    property CAZ: Double readonly dispid 298;
    property CIZ: Double readonly dispid 299;
    property OSN: Double readonly dispid 300;
    property OPG: Double readonly dispid 301;
    property SNM: WideString readonly dispid 302;
    property OOT: Double readonly dispid 303;
    property Tap: Double readonly dispid 304;
    property TRP: Double readonly dispid 305;
    property USZ: Double readonly dispid 306;
    property USX: Double readonly dispid 307;
    property RSZ: Double readonly dispid 308;
    property RSX: Double readonly dispid 309;
    property RBO: Double readonly dispid 310;
    property TZC: Double readonly dispid 311;
    property TXC: Double readonly dispid 312;
    property XTX: Double readonly dispid 313;
    property XTY: Double readonly dispid 314;
    property XTZ: Double readonly dispid 315;
    property YTX: Double readonly dispid 316;
    property YTY: Double readonly dispid 317;
    property YTZ: Double readonly dispid 318;
    property ZTX: Double readonly dispid 319;
    property ZTY: Double readonly dispid 320;
    property ZTZ: Double readonly dispid 321;
    property FTX: Double readonly dispid 322;
    property FTY: Double readonly dispid 323;
    property FTZ: Double readonly dispid 324;
    property ZPD: Double readonly dispid 325;
    property ZPM: Double readonly dispid 326;
    property FRD: Double readonly dispid 327;
    property BFP: Double readonly dispid 328;
    property TZP: Double readonly dispid 329;
    property RRF: Double readonly dispid 330;
    property FRR: Double readonly dispid 331;
    property SSB: Double readonly dispid 332;
    property TDA: Double readonly dispid 333;
    property TSA: Double readonly dispid 334;
    property CHM: Double readonly dispid 335;
    property PRD: Double readonly dispid 336;
    property SCD: Double readonly dispid 337;
    property SCR: Double readonly dispid 338;
    property SCA: Double readonly dispid 339;
    property SHP: Double readonly dispid 340;
    property CDF: Double readonly dispid 341;
    property CDL: Double readonly dispid 342;
    property BDR: Double readonly dispid 343;
    property MNA: WideString readonly dispid 344;
    property NMM: Double readonly dispid 345;
    property MMN: Double readonly dispid 346;
    property MCX: Double readonly dispid 347;
    property MCY: Double readonly dispid 348;
    property MCZ: Double readonly dispid 349;
    property MMX: Double readonly dispid 350;
    property MMY: Double readonly dispid 351;
    property MMZ: Double readonly dispid 352;
    property MIX: Double readonly dispid 353;
    property MIY: Double readonly dispid 354;
    property MIZ: Double readonly dispid 355;
    property MRN: Double readonly dispid 356;
    property MMF: Double readonly dispid 357;
    property SHM: Double readonly dispid 358;
    property SUA: Double readonly dispid 359;
    property SUL: Double readonly dispid 360;
    property SUN: Integer readonly dispid 361;
    property SEL: Integer readonly dispid 362;
    property SLX: Double readonly dispid 363;
    property SLY: Double readonly dispid 364;
    property SLZ: Double readonly dispid 365;
    property SGX: Double readonly dispid 366;
    property SGY: Double readonly dispid 367;
    property SGZ: Double readonly dispid 368;
    property WRZ: Double readonly dispid 369;
  end;

// *********************************************************************//
// Interface: IPostArrayVariables
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {434E4AB0-B46B-4869-93AA-13E474390A04}
// *********************************************************************//
  IPostArrayVariables = interface(IDispatch)
    ['{434E4AB0-B46B-4869-93AA-13E474390A04}']
    function Get_T(Index: Integer): Double; safecall;
    function Get_OFS(Index: Integer): Double; safecall;
    function Get_TT(Index: Integer): Double; safecall;
    function Get_TR(Index: Integer): Double; safecall;
    function Get_TD(Index: Integer): Double; safecall;
    function Get_TL(Index: Integer): Double; safecall;
    function Get_HN(Index: Integer): Double; safecall;
    function Get_TOX(Index: Integer): Double; safecall;
    function Get_TOZ(Index: Integer): Double; safecall;
    function Get_TNV(Index: Integer): Double; safecall;
    function Get_TFB(Index: Integer): Double; safecall;
    function Get_TAB(Index: Integer): Double; safecall;
    function Get_TPD(Index: Integer): Double; safecall;
    function Get_WPO(Index: Integer): Double; safecall;
    function Get_CWP(Index: Integer): Double; safecall;
    function Get_GLX(Index: Integer): Double; safecall;
    function Get_GLY(Index: Integer): Double; safecall;
    function Get_GLZ(Index: Integer): Double; safecall;
    function Get_LGX(Index: Integer): Double; safecall;
    function Get_LGY(Index: Integer): Double; safecall;
    function Get_LGZ(Index: Integer): Double; safecall;
    function Get_LDX(Index: Integer): Double; safecall;
    function Get_LDY(Index: Integer): Double; safecall;
    function Get_LDZ(Index: Integer): Double; safecall;
    function Get_WAA(Index: Integer): Double; safecall;
    function Get_WAB(Index: Integer): Double; safecall;
    function Get_WAC(Index: Integer): Double; safecall;
    function Get_WTA(Index: Integer): Double; safecall;
    function Get_WTB(Index: Integer): Double; safecall;
    function Get_WTC(Index: Integer): Double; safecall;
    function Get_WOX(Index: Integer): Double; safecall;
    function Get_WOY(Index: Integer): Double; safecall;
    function Get_WVF(Index: Integer): Double; safecall;
    function Get_PAT(Index: Integer): OleVariant; safecall;
    function Get_EAT(Index: Integer): OleVariant; safecall;
    function Get_TAT(Index: Integer): OleVariant; safecall;
    function Get_WAT(Index: Integer): OleVariant; safecall;
    function Get_GAT(Index: Integer): OleVariant; safecall;
    function Get_WPN(Index: Integer): WideString; safecall;
    function Get_Tool(Index: Integer): IMillTool; safecall;
    function Get_TNM(Index: Integer): WideString; safecall;
    function Get_TNT(Index: Integer): WideString; safecall;
    function Get_WorkPlane(Index: Integer): IWorkPlane; safecall;
    function Get_CLN(Index: Integer): WideString; safecall;
    function Get_MCN(Index: Integer): Double; safecall;
    function Get_CAX(Index: Integer): Double; safecall;
    function Get_CAY(Index: Integer): Double; safecall;
    function Get_CLA(Index: Integer): Double; safecall;
    function Get_CAZ(Index: Integer): Double; safecall;
    function Get_CAG(Index: Integer): Double; safecall;
    function Get_MNA(Index: Integer): WideString; safecall;
    function Get_MMN(Index: Integer): Double; safecall;
    function Get_MMX(Index: Integer): Double; safecall;
    function Get_MMY(Index: Integer): Double; safecall;
    function Get_MMZ(Index: Integer): Double; safecall;
    function Get_SUC(Index: Integer): Integer; safecall;
    function Get_WRZ(Index: Integer): Double; safecall;
    property T[Index: Integer]: Double read Get_T;
    property OFS[Index: Integer]: Double read Get_OFS;
    property TT[Index: Integer]: Double read Get_TT;
    property TR[Index: Integer]: Double read Get_TR;
    property TD[Index: Integer]: Double read Get_TD;
    property TL[Index: Integer]: Double read Get_TL;
    property HN[Index: Integer]: Double read Get_HN;
    property TOX[Index: Integer]: Double read Get_TOX;
    property TOZ[Index: Integer]: Double read Get_TOZ;
    property TNV[Index: Integer]: Double read Get_TNV;
    property TFB[Index: Integer]: Double read Get_TFB;
    property TAB[Index: Integer]: Double read Get_TAB;
    property TPD[Index: Integer]: Double read Get_TPD;
    property WPO[Index: Integer]: Double read Get_WPO;
    property CWP[Index: Integer]: Double read Get_CWP;
    property GLX[Index: Integer]: Double read Get_GLX;
    property GLY[Index: Integer]: Double read Get_GLY;
    property GLZ[Index: Integer]: Double read Get_GLZ;
    property LGX[Index: Integer]: Double read Get_LGX;
    property LGY[Index: Integer]: Double read Get_LGY;
    property LGZ[Index: Integer]: Double read Get_LGZ;
    property LDX[Index: Integer]: Double read Get_LDX;
    property LDY[Index: Integer]: Double read Get_LDY;
    property LDZ[Index: Integer]: Double read Get_LDZ;
    property WAA[Index: Integer]: Double read Get_WAA;
    property WAB[Index: Integer]: Double read Get_WAB;
    property WAC[Index: Integer]: Double read Get_WAC;
    property WTA[Index: Integer]: Double read Get_WTA;
    property WTB[Index: Integer]: Double read Get_WTB;
    property WTC[Index: Integer]: Double read Get_WTC;
    property WOX[Index: Integer]: Double read Get_WOX;
    property WOY[Index: Integer]: Double read Get_WOY;
    property WVF[Index: Integer]: Double read Get_WVF;
    property PAT[Index: Integer]: OleVariant read Get_PAT;
    property EAT[Index: Integer]: OleVariant read Get_EAT;
    property TAT[Index: Integer]: OleVariant read Get_TAT;
    property WAT[Index: Integer]: OleVariant read Get_WAT;
    property GAT[Index: Integer]: OleVariant read Get_GAT;
    property WPN[Index: Integer]: WideString read Get_WPN;
    property Tool[Index: Integer]: IMillTool read Get_Tool;
    property TNM[Index: Integer]: WideString read Get_TNM;
    property TNT[Index: Integer]: WideString read Get_TNT;
    property WorkPlane[Index: Integer]: IWorkPlane read Get_WorkPlane;
    property CLN[Index: Integer]: WideString read Get_CLN;
    property MCN[Index: Integer]: Double read Get_MCN;
    property CAX[Index: Integer]: Double read Get_CAX;
    property CAY[Index: Integer]: Double read Get_CAY;
    property CLA[Index: Integer]: Double read Get_CLA;
    property CAZ[Index: Integer]: Double read Get_CAZ;
    property CAG[Index: Integer]: Double read Get_CAG;
    property MNA[Index: Integer]: WideString read Get_MNA;
    property MMN[Index: Integer]: Double read Get_MMN;
    property MMX[Index: Integer]: Double read Get_MMX;
    property MMY[Index: Integer]: Double read Get_MMY;
    property MMZ[Index: Integer]: Double read Get_MMZ;
    property SUC[Index: Integer]: Integer read Get_SUC;
    property WRZ[Index: Integer]: Double read Get_WRZ;
  end;

// *********************************************************************//
// DispIntf:  IPostArrayVariablesDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {434E4AB0-B46B-4869-93AA-13E474390A04}
// *********************************************************************//
  IPostArrayVariablesDisp = dispinterface
    ['{434E4AB0-B46B-4869-93AA-13E474390A04}']
    property T[Index: Integer]: Double readonly dispid 1;
    property OFS[Index: Integer]: Double readonly dispid 2;
    property TT[Index: Integer]: Double readonly dispid 3;
    property TR[Index: Integer]: Double readonly dispid 4;
    property TD[Index: Integer]: Double readonly dispid 5;
    property TL[Index: Integer]: Double readonly dispid 6;
    property HN[Index: Integer]: Double readonly dispid 7;
    property TOX[Index: Integer]: Double readonly dispid 8;
    property TOZ[Index: Integer]: Double readonly dispid 9;
    property TNV[Index: Integer]: Double readonly dispid 10;
    property TFB[Index: Integer]: Double readonly dispid 11;
    property TAB[Index: Integer]: Double readonly dispid 12;
    property TPD[Index: Integer]: Double readonly dispid 13;
    property WPO[Index: Integer]: Double readonly dispid 14;
    property CWP[Index: Integer]: Double readonly dispid 15;
    property GLX[Index: Integer]: Double readonly dispid 16;
    property GLY[Index: Integer]: Double readonly dispid 17;
    property GLZ[Index: Integer]: Double readonly dispid 18;
    property LGX[Index: Integer]: Double readonly dispid 19;
    property LGY[Index: Integer]: Double readonly dispid 20;
    property LGZ[Index: Integer]: Double readonly dispid 21;
    property LDX[Index: Integer]: Double readonly dispid 22;
    property LDY[Index: Integer]: Double readonly dispid 23;
    property LDZ[Index: Integer]: Double readonly dispid 24;
    property WAA[Index: Integer]: Double readonly dispid 25;
    property WAB[Index: Integer]: Double readonly dispid 26;
    property WAC[Index: Integer]: Double readonly dispid 27;
    property WTA[Index: Integer]: Double readonly dispid 28;
    property WTB[Index: Integer]: Double readonly dispid 29;
    property WTC[Index: Integer]: Double readonly dispid 30;
    property WOX[Index: Integer]: Double readonly dispid 31;
    property WOY[Index: Integer]: Double readonly dispid 32;
    property WVF[Index: Integer]: Double readonly dispid 33;
    property PAT[Index: Integer]: OleVariant readonly dispid 34;
    property EAT[Index: Integer]: OleVariant readonly dispid 35;
    property TAT[Index: Integer]: OleVariant readonly dispid 36;
    property WAT[Index: Integer]: OleVariant readonly dispid 37;
    property GAT[Index: Integer]: OleVariant readonly dispid 38;
    property WPN[Index: Integer]: WideString readonly dispid 39;
    property Tool[Index: Integer]: IMillTool readonly dispid 40;
    property TNM[Index: Integer]: WideString readonly dispid 41;
    property TNT[Index: Integer]: WideString readonly dispid 42;
    property WorkPlane[Index: Integer]: IWorkPlane readonly dispid 43;
    property CLN[Index: Integer]: WideString readonly dispid 44;
    property MCN[Index: Integer]: Double readonly dispid 45;
    property CAX[Index: Integer]: Double readonly dispid 46;
    property CAY[Index: Integer]: Double readonly dispid 47;
    property CLA[Index: Integer]: Double readonly dispid 48;
    property CAZ[Index: Integer]: Double readonly dispid 49;
    property CAG[Index: Integer]: Double readonly dispid 50;
    property MNA[Index: Integer]: WideString readonly dispid 51;
    property MMN[Index: Integer]: Double readonly dispid 52;
    property MMX[Index: Integer]: Double readonly dispid 53;
    property MMY[Index: Integer]: Double readonly dispid 54;
    property MMZ[Index: Integer]: Double readonly dispid 55;
    property SUC[Index: Integer]: Integer readonly dispid 56;
    property WRZ[Index: Integer]: Double readonly dispid 57;
  end;

// *********************************************************************//
// Interface: IPostSimulation
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {FEF0652E-2941-49DB-A374-EE59BBF8CD7C}
// *********************************************************************//
  IPostSimulation = interface(IDispatch)
    ['{FEF0652E-2941-49DB-A374-EE59BBF8CD7C}']
    procedure AddLineMoveAngles(Move: AcamMoveType; X: Double; Y: Double; Z: Double; A: Double; 
                                B: Double; C: Double); safecall;
    procedure AddLineMoveToolVector(Move: AcamMoveType; X: Double; Y: Double; Z: Double; 
                                    ToolVectorX: Double; ToolVectorY: Double; ToolVectorZ: Double); safecall;
    procedure AddArcMoveAngles(Move: AcamMoveType; XC: Double; YC: Double; ZC: Double; X: Double; 
                               Y: Double; Z: Double; IncludedAngle: Double; CW: WordBool; 
                               Radius: Double; AxisX: Double; AxisY: Double; AxisZ: Double; 
                               A: Double; B: Double; C: Double); safecall;
    procedure AddArcMoveToolVector(Move: AcamMoveType; XC: Double; YC: Double; ZC: Double; 
                                   X: Double; Y: Double; Z: Double; IncludedAngle: Double; 
                                   CW: WordBool; Radius: Double; AxisX: Double; AxisY: Double; 
                                   AxisZ: Double; ToolVectorX: Double; ToolVectorY: Double; 
                                   ToolVectorZ: Double); safecall;
    procedure SetFeedRate(FeedRate: Double); safecall;
    procedure AddLineMove(Move: AcamMoveType; X: OleVariant; Y: OleVariant; Z: OleVariant); safecall;
    procedure AddLineMoveAngles2(Move: AcamMoveType; X: OleVariant; Y: OleVariant; Z: OleVariant; 
                                 A: OleVariant; B: OleVariant; C: OleVariant); safecall;
    procedure AddLineMoveToolVector2(Move: AcamMoveType; X: OleVariant; Y: OleVariant; 
                                     Z: OleVariant; ToolVectorX: Double; ToolVectorY: Double; 
                                     ToolVectorZ: Double); safecall;
    procedure AddArcMove(Move: AcamMoveType; XC: Double; YC: Double; ZC: Double; X: Double; 
                         Y: Double; Z: Double; IncludedAngle: Double; CW: WordBool; Radius: Double; 
                         AxisX: Double; AxisY: Double; AxisZ: Double); safecall;
    procedure AddArcMoveAngles2(Move: AcamMoveType; XC: Double; YC: Double; ZC: Double; X: Double; 
                                Y: Double; Z: Double; IncludedAngle: Double; CW: WordBool; 
                                Radius: Double; AxisX: Double; AxisY: Double; AxisZ: Double; 
                                A: OleVariant; B: OleVariant; C: OleVariant); safecall;
    procedure AddRotation(Move: AcamMoveType; A: OleVariant; B: OleVariant; C: OleVariant); safecall;
    procedure AddFixedAxisMove(Move: AcamMoveType; Axis: AcamPostSimAxis; xyz: AcamPostSimCoords; 
                               X: Double; Y: Double; Z: Double); safecall;
    procedure AddFixedAxisMoveAngles(Move: AcamMoveType; Axis: AcamPostSimAxis; 
                                     xyz: AcamPostSimCoords; X: Double; Y: Double; Z: Double; 
                                     A: OleVariant; B: OleVariant; C: OleVariant); safecall;
    procedure AddFixedAxisMoveToolVector(Move: AcamMoveType; Axis: AcamPostSimAxis; 
                                         xyz: AcamPostSimCoords; X: Double; Y: Double; Z: Double; 
                                         ToolVectorX: Double; ToolVectorY: Double; 
                                         ToolVectorZ: Double); safecall;
  end;

// *********************************************************************//
// DispIntf:  IPostSimulationDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {FEF0652E-2941-49DB-A374-EE59BBF8CD7C}
// *********************************************************************//
  IPostSimulationDisp = dispinterface
    ['{FEF0652E-2941-49DB-A374-EE59BBF8CD7C}']
    procedure AddLineMoveAngles(Move: AcamMoveType; X: Double; Y: Double; Z: Double; A: Double; 
                                B: Double; C: Double); dispid 1;
    procedure AddLineMoveToolVector(Move: AcamMoveType; X: Double; Y: Double; Z: Double; 
                                    ToolVectorX: Double; ToolVectorY: Double; ToolVectorZ: Double); dispid 2;
    procedure AddArcMoveAngles(Move: AcamMoveType; XC: Double; YC: Double; ZC: Double; X: Double; 
                               Y: Double; Z: Double; IncludedAngle: Double; CW: WordBool; 
                               Radius: Double; AxisX: Double; AxisY: Double; AxisZ: Double; 
                               A: Double; B: Double; C: Double); dispid 3;
    procedure AddArcMoveToolVector(Move: AcamMoveType; XC: Double; YC: Double; ZC: Double; 
                                   X: Double; Y: Double; Z: Double; IncludedAngle: Double; 
                                   CW: WordBool; Radius: Double; AxisX: Double; AxisY: Double; 
                                   AxisZ: Double; ToolVectorX: Double; ToolVectorY: Double; 
                                   ToolVectorZ: Double); dispid 4;
    procedure SetFeedRate(FeedRate: Double); dispid 5;
    procedure AddLineMove(Move: AcamMoveType; X: OleVariant; Y: OleVariant; Z: OleVariant); dispid 6;
    procedure AddLineMoveAngles2(Move: AcamMoveType; X: OleVariant; Y: OleVariant; Z: OleVariant; 
                                 A: OleVariant; B: OleVariant; C: OleVariant); dispid 7;
    procedure AddLineMoveToolVector2(Move: AcamMoveType; X: OleVariant; Y: OleVariant; 
                                     Z: OleVariant; ToolVectorX: Double; ToolVectorY: Double; 
                                     ToolVectorZ: Double); dispid 8;
    procedure AddArcMove(Move: AcamMoveType; XC: Double; YC: Double; ZC: Double; X: Double; 
                         Y: Double; Z: Double; IncludedAngle: Double; CW: WordBool; Radius: Double; 
                         AxisX: Double; AxisY: Double; AxisZ: Double); dispid 9;
    procedure AddArcMoveAngles2(Move: AcamMoveType; XC: Double; YC: Double; ZC: Double; X: Double; 
                                Y: Double; Z: Double; IncludedAngle: Double; CW: WordBool; 
                                Radius: Double; AxisX: Double; AxisY: Double; AxisZ: Double; 
                                A: OleVariant; B: OleVariant; C: OleVariant); dispid 10;
    procedure AddRotation(Move: AcamMoveType; A: OleVariant; B: OleVariant; C: OleVariant); dispid 11;
    procedure AddFixedAxisMove(Move: AcamMoveType; Axis: AcamPostSimAxis; xyz: AcamPostSimCoords; 
                               X: Double; Y: Double; Z: Double); dispid 12;
    procedure AddFixedAxisMoveAngles(Move: AcamMoveType; Axis: AcamPostSimAxis; 
                                     xyz: AcamPostSimCoords; X: Double; Y: Double; Z: Double; 
                                     A: OleVariant; B: OleVariant; C: OleVariant); dispid 13;
    procedure AddFixedAxisMoveToolVector(Move: AcamMoveType; Axis: AcamPostSimAxis; 
                                         xyz: AcamPostSimCoords; X: Double; Y: Double; Z: Double; 
                                         ToolVectorX: Double; ToolVectorY: Double; 
                                         ToolVectorZ: Double); dispid 14;
  end;

// *********************************************************************//
// Interface: ISolidPartEx
// Flags:     (144) Hidden NonExtensible
// GUID:      {BC20FE31-B433-48F3-B7D0-C4D68C9C3842}
// *********************************************************************//
  ISolidPartEx = interface(IUnknown)
    ['{BC20FE31-B433-48F3-B7D0-C4D68C9C3842}']
    function GetNumberOfItems(out pNumberOfItems: Integer): HResult; stdcall;
    function GetMaxNumberOfPointsInItem(out pMaxNumberOfPointsInItem: Integer): HResult; stdcall;
    function GetNumberOfPointsInItem(ItemNumber: Integer; out pNumberOfPointsInItem: Integer): HResult; stdcall;
    function GetItemCoords(ItemNumber: Integer; out pCoords: Double): HResult; stdcall;
    function PutItemCoords(ItemNumber: Integer; var pCoords: Double): HResult; stdcall;
    function SetExtents: HResult; stdcall;
    function SaveForUndo: HResult; stdcall;
    function CopyEx(out pNewPart: ISolidPart): HResult; stdcall;
    function Rotate(Angle: Double; X1: Double; Y1: Double; Z1: Double; X2: Double; Y2: Double; 
                    Z2: Double): HResult; stdcall;
    function GetExtentInViewport(var Tmat: Double; out pExtent: Double): HResult; stdcall;
    function Delete: HResult; stdcall;
    function Move(X: Double; Y: Double; Z: Double): HResult; stdcall;
    function GetNativeObject(out pObject: IDispatch): HResult; stdcall;
  end;

// *********************************************************************//
// Interface: IPartFacets
// Flags:     (144) Hidden NonExtensible
// GUID:      {6AD450F4-68BC-4157-A65A-6D3B5BDFDDAD}
// *********************************************************************//
  IPartFacets = interface(IUnknown)
    ['{6AD450F4-68BC-4157-A65A-6D3B5BDFDDAD}']
    function FacetsStart(Tolerance: Double; out pNumberofFacets: Integer): HResult; stdcall;
    function FacetsGetNext(out pCoords: Double): HResult; stdcall;
    function FacetsFree: HResult; stdcall;
  end;

// *********************************************************************//
// Interface: ISolidPartFaceList
// Flags:     (144) Hidden NonExtensible
// GUID:      {601E4BD6-ECFC-4484-B2DD-10688FD250AB}
// *********************************************************************//
  ISolidPartFaceList = interface(IUnknown)
    ['{601E4BD6-ECFC-4484-B2DD-10688FD250AB}']
    function IDsOfSelectedFaces(out pNumberOfFaces: Integer; out pFaces: PInteger1): HResult; stdcall;
    function GetFaceListExtent(NumberOfFaces: Integer; var pFaces: Integer; out pCoords: Double): HResult; stdcall;
    function GetFaceListFacets(NumberOfFaces: Integer; var pFaces: Integer; 
                               out pPartFacets: IPartFacets): HResult; stdcall;
    function SelectFaceList(NumberOfFaces: Integer; var pFaces: Integer; Selected: WordBool): HResult; stdcall;
    function GetFaceListObjects(NumberOfFaces: Integer; var pFaces: Integer; var pFlags: Integer; 
                                const pAlphacamObjects: IAlphacamObjects): HResult; stdcall;
    function IDsOfSelectedEdges(out pNumberOfEdges: Integer; out pEdges: PInteger1): HResult; stdcall;
    function SelectEdgeList(NumberOfEdges: Integer; var pEdges: Integer; Selected: WordBool): HResult; stdcall;
    function GetEdgeListObjects(NumberOfEdges: Integer; var pEdges: Integer; var pFlags: Integer; 
                                const pAlphacamObjects: IAlphacamObjects): HResult; stdcall;
  end;

// *********************************************************************//
// Interface: ICommandItemEvents
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {2AFB8D37-E60B-474D-A203-12A2E192A108}
// *********************************************************************//
  ICommandItemEvents = interface(IDispatch)
    ['{2AFB8D37-E60B-474D-A203-12A2E192A108}']
    procedure OnCommand; safecall;
    function OnUpdate: AcamOnUpdateReturn; safecall;
  end;

// *********************************************************************//
// DispIntf:  ICommandItemEventsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {2AFB8D37-E60B-474D-A203-12A2E192A108}
// *********************************************************************//
  ICommandItemEventsDisp = dispinterface
    ['{2AFB8D37-E60B-474D-A203-12A2E192A108}']
    procedure OnCommand; dispid 1;
    function OnUpdate: AcamOnUpdateReturn; dispid 2;
  end;

// *********************************************************************//
// Interface: IAddInInterfaceEvents
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {56F026E6-5652-4D6F-B2B5-11AF5B1AD6BB}
// *********************************************************************//
  IAddInInterfaceEvents = interface(IDispatch)
    ['{56F026E6-5652-4D6F-B2B5-11AF5B1AD6BB}']
    procedure InitAlphacamAddIn(Action: AcamInitAddInAction; const Data: IEventData); safecall;
    procedure AfterInputCad(Type_: AcamCadType; const FileName: WideString); safecall;
    procedure BeforeInputCad(Type_: AcamCadType; const Data: IEventDataFileName); safecall;
    procedure BeforeOpenFile(const Data: IEventDataFileName); safecall;
    procedure BeforeSaveFile(const Data: IEventDataFileName); safecall;
    procedure BeforeSaveAsFile(const Data: IEventDataFileName); safecall;
    procedure BeforeOutputNc(const Data: IEventDataFileName); safecall;
    procedure BeforeOpenPost(const Data: IEventDataFileName); safecall;
    procedure BeforeInsertFile(const Data: IEventDataFileName); safecall;
    procedure BeforeInputNc(const Data: IEventDataFileName); safecall;
    procedure BeforeSelectTool(const Data: IEventDataFileName); safecall;
    procedure BeforeChangeTool(const Data: IEventDataFileName); safecall;
    procedure GetUIVersion(LastVersion: Integer; const Data: IEventDataUIVersion); safecall;
    procedure AfterOpenFile(const FileName: WideString); safecall;
    procedure AfterSaveFile(const FileName: WideString); safecall;
    procedure AfterOutputNc(const FileName: WideString); safecall;
    procedure AfterInputNc(const FileName: WideString); safecall;
    procedure BeforeCreateNc(const Data: IEventData); safecall;
    procedure BeforeOutputNcDialogBox(const Data: IEventData); safecall;
    procedure BeforeDefineTool(const Data: IEventData); safecall;
    procedure BeforeCut2AxisShape(const Data: IEventData); safecall;
    procedure BeforeCut4AxisShape(const Data: IEventData); safecall;
    procedure BeforeConicCuts(const Data: IEventData); safecall;
    procedure BeforeCutPath(const Data: IEventData); safecall;
    procedure BeforeRoughFinish(const Data: IEventData); safecall;
    procedure BeforeSaw(const Data: IEventData); safecall;
    procedure BeforeClearArea(const Data: IEventData); safecall;
    procedure BeforePocket(const Data: IEventData); safecall;
    procedure BeforeDrillTap(const Data: IEventData); safecall;
    procedure BeforeMachineHoles(const Data: IEventData); safecall;
    procedure BeforePocketHoles(const Data: IEventData); safecall;
    procedure BeforeEngrave(const Data: IEventData); safecall;
    procedure BeforeCutSplineOrPolyline(const Data: IEventData); safecall;
    procedure BeforeSurfaceMachining(const Data: IEventData); safecall;
    procedure BeforeSolidMachining(const Data: IEventData); safecall;
    procedure BeforeManualToolpath(const Data: IEventData); safecall;
    procedure BeforeCutBetweenTwoGeometries(const Data: IEventData); safecall;
    procedure BeforeClose(const Data: IEventData); safecall;
    procedure BeforeTurningMachining(Method: AcamTurningMethod; const Data: IEventData); safecall;
    procedure BeforeExit; safecall;
    procedure AfterCreateNc; safecall;
    procedure BeforeReadingCad; safecall;
    procedure BeforeEditClampMove(const Path: IPath; const Data: IEventData); safecall;
    procedure AfterSelectTool(const Tool: IMillTool); safecall;
    procedure BeforeEditTool(const Tool: IMillTool; const Data: IEventData); safecall;
    procedure AfterEditTool(const Tool: IMillTool); safecall;
    procedure BeforeCheckToolChangePosition(const Tool: IMillTool; const Data: IEventData); safecall;
    procedure BeforeUnload; safecall;
    procedure AfterMachining(const EventName: WideString; const Paths: IPaths; Redo: WordBool); safecall;
    procedure AfterTurningMachining(Method: AcamTurningMethod; const Paths: IPaths); safecall;
    procedure CallAddInOpFunction(const FunctionName: WideString; const Geos: IDispatch; 
                                  const MachiningData: IDispatch; const Data: IEventData); safecall;
    procedure CallAddInImporter(const FunctionName: WideString; const FileName: WideString; 
                                const Settings: IDispatch); safecall;
    procedure CallAddInImporterCheck(const FunctionName: WideString; const FileName: WideString; 
                                     const Data: IEventData); safecall;
    procedure CallAddInExporter(const FunctionName: WideString; const FileName: WideString); safecall;
    procedure GetFeedsAndSpeedsButtonText(const Data: IEventDataText); safecall;
    procedure NewFeedsAndSpeed(const MillData: IMillData; const Tool: IMillTool; 
                               const Data: IEventData); safecall;
    procedure Before3DMachining(const Data: IEventData); safecall;
    procedure BeforeSaveSolidPart(const SolidPart: ISolidPart; const FileName: WideString; 
                                  const Data: IEventDataFileName); safecall;
    procedure BeforeConstraintsEvaluate; safecall;
    procedure AfterConstraintsEvaluate; safecall;
    procedure BeforeConstraintsAlgebraApplied; safecall;
    procedure AfterConstraintsAlgebraApplied; safecall;
    procedure BeforeConstraintsApply; safecall;
    procedure AfterConstraintsApply; safecall;
    procedure BeforeJetProfiling(const Data: IEventData); safecall;
    procedure BeforeJetClearArea(const Data: IEventData); safecall;
    procedure BeforeJetCutHoles(const Data: IEventData); safecall;
    procedure AfterFileNew; safecall;
    procedure BeforeLoadToolTurret(const Data: IEventDataFileName); safecall;
    procedure BeforeLoadToolMultiDrill(const Data: IEventDataFileName); safecall;
    procedure BeforeChamfering(const Data: IEventData); safecall;
    procedure UserGet2DPoint(Action: Integer; X: Double; Y: Double); safecall;
    procedure UserGet3DPoint(Action: Integer; X: Double; Y: Double; Z: Double); safecall;
  end;

// *********************************************************************//
// DispIntf:  IAddInInterfaceEventsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {56F026E6-5652-4D6F-B2B5-11AF5B1AD6BB}
// *********************************************************************//
  IAddInInterfaceEventsDisp = dispinterface
    ['{56F026E6-5652-4D6F-B2B5-11AF5B1AD6BB}']
    procedure InitAlphacamAddIn(Action: AcamInitAddInAction; const Data: IEventData); dispid 1610743808;
    procedure AfterInputCad(Type_: AcamCadType; const FileName: WideString); dispid 1610743809;
    procedure BeforeInputCad(Type_: AcamCadType; const Data: IEventDataFileName); dispid 1610743810;
    procedure BeforeOpenFile(const Data: IEventDataFileName); dispid 1610743811;
    procedure BeforeSaveFile(const Data: IEventDataFileName); dispid 1610743812;
    procedure BeforeSaveAsFile(const Data: IEventDataFileName); dispid 1610743813;
    procedure BeforeOutputNc(const Data: IEventDataFileName); dispid 1610743814;
    procedure BeforeOpenPost(const Data: IEventDataFileName); dispid 1610743815;
    procedure BeforeInsertFile(const Data: IEventDataFileName); dispid 1610743816;
    procedure BeforeInputNc(const Data: IEventDataFileName); dispid 1610743817;
    procedure BeforeSelectTool(const Data: IEventDataFileName); dispid 1610743818;
    procedure BeforeChangeTool(const Data: IEventDataFileName); dispid 1610743819;
    procedure GetUIVersion(LastVersion: Integer; const Data: IEventDataUIVersion); dispid 1610743820;
    procedure AfterOpenFile(const FileName: WideString); dispid 1610743821;
    procedure AfterSaveFile(const FileName: WideString); dispid 1610743822;
    procedure AfterOutputNc(const FileName: WideString); dispid 1610743823;
    procedure AfterInputNc(const FileName: WideString); dispid 1610743824;
    procedure BeforeCreateNc(const Data: IEventData); dispid 1610743825;
    procedure BeforeOutputNcDialogBox(const Data: IEventData); dispid 1610743826;
    procedure BeforeDefineTool(const Data: IEventData); dispid 1610743827;
    procedure BeforeCut2AxisShape(const Data: IEventData); dispid 1610743828;
    procedure BeforeCut4AxisShape(const Data: IEventData); dispid 1610743829;
    procedure BeforeConicCuts(const Data: IEventData); dispid 1610743830;
    procedure BeforeCutPath(const Data: IEventData); dispid 1610743831;
    procedure BeforeRoughFinish(const Data: IEventData); dispid 1610743832;
    procedure BeforeSaw(const Data: IEventData); dispid 1610743833;
    procedure BeforeClearArea(const Data: IEventData); dispid 1610743834;
    procedure BeforePocket(const Data: IEventData); dispid 1610743835;
    procedure BeforeDrillTap(const Data: IEventData); dispid 1610743836;
    procedure BeforeMachineHoles(const Data: IEventData); dispid 1610743837;
    procedure BeforePocketHoles(const Data: IEventData); dispid 1610743838;
    procedure BeforeEngrave(const Data: IEventData); dispid 1610743839;
    procedure BeforeCutSplineOrPolyline(const Data: IEventData); dispid 1610743840;
    procedure BeforeSurfaceMachining(const Data: IEventData); dispid 1610743841;
    procedure BeforeSolidMachining(const Data: IEventData); dispid 1610743842;
    procedure BeforeManualToolpath(const Data: IEventData); dispid 1610743843;
    procedure BeforeCutBetweenTwoGeometries(const Data: IEventData); dispid 1610743844;
    procedure BeforeClose(const Data: IEventData); dispid 1610743845;
    procedure BeforeTurningMachining(Method: AcamTurningMethod; const Data: IEventData); dispid 1610743846;
    procedure BeforeExit; dispid 1610743847;
    procedure AfterCreateNc; dispid 1610743848;
    procedure BeforeReadingCad; dispid 1610743849;
    procedure BeforeEditClampMove(const Path: IPath; const Data: IEventData); dispid 1610743850;
    procedure AfterSelectTool(const Tool: IMillTool); dispid 1610743851;
    procedure BeforeEditTool(const Tool: IMillTool; const Data: IEventData); dispid 1610743852;
    procedure AfterEditTool(const Tool: IMillTool); dispid 1610743853;
    procedure BeforeCheckToolChangePosition(const Tool: IMillTool; const Data: IEventData); dispid 1610743854;
    procedure BeforeUnload; dispid 1610743855;
    procedure AfterMachining(const EventName: WideString; const Paths: IPaths; Redo: WordBool); dispid 1610743856;
    procedure AfterTurningMachining(Method: AcamTurningMethod; const Paths: IPaths); dispid 1610743857;
    procedure CallAddInOpFunction(const FunctionName: WideString; const Geos: IDispatch; 
                                  const MachiningData: IDispatch; const Data: IEventData); dispid 1610743858;
    procedure CallAddInImporter(const FunctionName: WideString; const FileName: WideString; 
                                const Settings: IDispatch); dispid 1610743859;
    procedure CallAddInImporterCheck(const FunctionName: WideString; const FileName: WideString; 
                                     const Data: IEventData); dispid 1610743860;
    procedure CallAddInExporter(const FunctionName: WideString; const FileName: WideString); dispid 1610743861;
    procedure GetFeedsAndSpeedsButtonText(const Data: IEventDataText); dispid 1610743862;
    procedure NewFeedsAndSpeed(const MillData: IMillData; const Tool: IMillTool; 
                               const Data: IEventData); dispid 1610743863;
    procedure Before3DMachining(const Data: IEventData); dispid 1610743864;
    procedure BeforeSaveSolidPart(const SolidPart: ISolidPart; const FileName: WideString; 
                                  const Data: IEventDataFileName); dispid 1610743865;
    procedure BeforeConstraintsEvaluate; dispid 1610743866;
    procedure AfterConstraintsEvaluate; dispid 1610743867;
    procedure BeforeConstraintsAlgebraApplied; dispid 1610743868;
    procedure AfterConstraintsAlgebraApplied; dispid 1610743869;
    procedure BeforeConstraintsApply; dispid 1610743870;
    procedure AfterConstraintsApply; dispid 1610743871;
    procedure BeforeJetProfiling(const Data: IEventData); dispid 1610743872;
    procedure BeforeJetClearArea(const Data: IEventData); dispid 1610743873;
    procedure BeforeJetCutHoles(const Data: IEventData); dispid 1610743874;
    procedure AfterFileNew; dispid 1610743875;
    procedure BeforeLoadToolTurret(const Data: IEventDataFileName); dispid 1610743876;
    procedure BeforeLoadToolMultiDrill(const Data: IEventDataFileName); dispid 1610743877;
    procedure BeforeChamfering(const Data: IEventData); dispid 1610743878;
    procedure UserGet2DPoint(Action: Integer; X: Double; Y: Double); dispid 1610743879;
    procedure UserGet3DPoint(Action: Integer; X: Double; Y: Double; Z: Double); dispid 1610743880;
  end;

// *********************************************************************//
// Interface: IEventData
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {949CFE96-84C5-47F2-9507-C8163574E28C}
// *********************************************************************//
  IEventData = interface(IDispatch)
    ['{949CFE96-84C5-47F2-9507-C8163574E28C}']
    procedure Set_ReturnCode(Param1: Integer); safecall;
    property ReturnCode: Integer write Set_ReturnCode;
  end;

// *********************************************************************//
// DispIntf:  IEventDataDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {949CFE96-84C5-47F2-9507-C8163574E28C}
// *********************************************************************//
  IEventDataDisp = dispinterface
    ['{949CFE96-84C5-47F2-9507-C8163574E28C}']
    property ReturnCode: Integer writeonly dispid 1;
  end;

// *********************************************************************//
// Interface: IEventDataFileName
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {77E86870-80A6-46B4-AA07-6D19A98EB74F}
// *********************************************************************//
  IEventDataFileName = interface(IDispatch)
    ['{77E86870-80A6-46B4-AA07-6D19A98EB74F}']
    procedure Set_ReturnCode(Param1: Integer); safecall;
    procedure Set_FileName(const Param1: WideString); safecall;
    property ReturnCode: Integer write Set_ReturnCode;
    property FileName: WideString write Set_FileName;
  end;

// *********************************************************************//
// DispIntf:  IEventDataFileNameDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {77E86870-80A6-46B4-AA07-6D19A98EB74F}
// *********************************************************************//
  IEventDataFileNameDisp = dispinterface
    ['{77E86870-80A6-46B4-AA07-6D19A98EB74F}']
    property ReturnCode: Integer writeonly dispid 1;
    property FileName: WideString writeonly dispid 2;
  end;

// *********************************************************************//
// Interface: IEventDataUIVersion
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {82C3BA5D-6123-45DC-B520-C010B570776A}
// *********************************************************************//
  IEventDataUIVersion = interface(IDispatch)
    ['{82C3BA5D-6123-45DC-B520-C010B570776A}']
    procedure Set_UIVersion(Param1: Integer); safecall;
    property UIVersion: Integer write Set_UIVersion;
  end;

// *********************************************************************//
// DispIntf:  IEventDataUIVersionDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {82C3BA5D-6123-45DC-B520-C010B570776A}
// *********************************************************************//
  IEventDataUIVersionDisp = dispinterface
    ['{82C3BA5D-6123-45DC-B520-C010B570776A}']
    property UIVersion: Integer writeonly dispid 1;
  end;

// *********************************************************************//
// Interface: IEventDataText
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {EBFCE0CC-9046-421F-A893-E584D9CA699A}
// *********************************************************************//
  IEventDataText = interface(IDispatch)
    ['{EBFCE0CC-9046-421F-A893-E584D9CA699A}']
    procedure Set_ReturnCode(Param1: Integer); safecall;
    procedure Set_Text(const Param1: WideString); safecall;
    property ReturnCode: Integer write Set_ReturnCode;
    property Text: WideString write Set_Text;
  end;

// *********************************************************************//
// DispIntf:  IEventDataTextDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {EBFCE0CC-9046-421F-A893-E584D9CA699A}
// *********************************************************************//
  IEventDataTextDisp = dispinterface
    ['{EBFCE0CC-9046-421F-A893-E584D9CA699A}']
    property ReturnCode: Integer writeonly dispid 1;
    property Text: WideString writeonly dispid 2;
  end;

// *********************************************************************//
// Interface: IAddInNotificationsEvents
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {94E69F72-F0C3-4615-8531-DC1659419773}
// *********************************************************************//
  IAddInNotificationsEvents = interface(IDispatch)
    ['{94E69F72-F0C3-4615-8531-DC1659419773}']
    procedure GeometriesUpdated; safecall;
    procedure GeometriesModified(Cmd: AcamCommand; const ModifiedPaths: IPaths; 
                                 const NewPaths: IPaths; const DeletedPaths: IPaths); safecall;
    procedure ToolPathsUpdated; safecall;
    procedure GeometryAdded(const Path: IPath); safecall;
    procedure TextAdded(const Text: IText); safecall;
    procedure SplineAdded(const Spline: ISpline); safecall;
    procedure SurfaceAdded(const Surface: ISurface); safecall;
    procedure OnGeometryNameChanged(const Path: IPath; const OldName: WideString; 
                                    const NewName: WideString); safecall;
    procedure OnToolpathNameChanged(const Path: IPath; const OldName: WideString; 
                                    const NewName: WideString); safecall;
    procedure OnWorkPlaneNameChanged(const WorkPlane: IWorkPlane; const OldName: WideString; 
                                     const NewName: WideString); safecall;
    procedure OnCloseTempDrawing(DrawingID: Integer); safecall;
  end;

// *********************************************************************//
// DispIntf:  IAddInNotificationsEventsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {94E69F72-F0C3-4615-8531-DC1659419773}
// *********************************************************************//
  IAddInNotificationsEventsDisp = dispinterface
    ['{94E69F72-F0C3-4615-8531-DC1659419773}']
    procedure GeometriesUpdated; dispid 1610743808;
    procedure GeometriesModified(Cmd: AcamCommand; const ModifiedPaths: IPaths; 
                                 const NewPaths: IPaths; const DeletedPaths: IPaths); dispid 1610743809;
    procedure ToolPathsUpdated; dispid 1610743810;
    procedure GeometryAdded(const Path: IPath); dispid 1610743811;
    procedure TextAdded(const Text: IText); dispid 1610743812;
    procedure SplineAdded(const Spline: ISpline); dispid 1610743813;
    procedure SurfaceAdded(const Surface: ISurface); dispid 1610743814;
    procedure OnGeometryNameChanged(const Path: IPath; const OldName: WideString; 
                                    const NewName: WideString); dispid 1610743815;
    procedure OnToolpathNameChanged(const Path: IPath; const OldName: WideString; 
                                    const NewName: WideString); dispid 1610743816;
    procedure OnWorkPlaneNameChanged(const WorkPlane: IWorkPlane; const OldName: WideString; 
                                     const NewName: WideString); dispid 1610743817;
    procedure OnCloseTempDrawing(DrawingID: Integer); dispid 1610743818;
  end;

// *********************************************************************//
// Interface: IAddInPostInterfaceEvents
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {5F114C37-7162-4769-ABED-35F02A4AC192}
// *********************************************************************//
  IAddInPostInterfaceEvents = interface(IDispatch)
    ['{5F114C37-7162-4769-ABED-35F02A4AC192}']
    procedure AfterCreateNc; safecall;
    procedure AfterOpenPost(const config: IPostConfigure); safecall;
    procedure AfterOutputNc(const FileName: WideString); safecall;
    procedure AfterPostSimulation; safecall;
    procedure BeforeCreateNc; safecall;
    procedure BeforePostSimulation; safecall;
    procedure FilterFunction(const Buffer: WideString; const Data: IEventDataText); safecall;
    procedure OutputBeginSub(const Data: IPostData); safecall;
    procedure OutputCallSub(const Data: IPostData); safecall;
    procedure OutputCancelTool(const Data: IPostData); safecall;
    procedure OutputCancelOriginShift(const Data: IPostData); safecall;
    procedure OutputChangeProgPoint(const Data: IPostData); safecall;
    procedure OutputCutAndMoveMaterial(const Data: IPostData); safecall;
    procedure OutputCutHoleCycleCancel(const Data: IPostData); safecall;
    procedure OutputCutHoleCycleFirstHole(const Data: IPostData); safecall;
    procedure OutputCutHoleCycleNextHoles(const Data: IPostData); safecall;
    procedure OutputDrillCycleCancel(const Data: IPostData); safecall;
    procedure OutputDrillCycleFirstHole(const Data: IPostData); safecall;
    procedure OutputDrillCycleNextHoles(const Data: IPostData); safecall;
    procedure OutputDrillCycleSubParameters(const Data: IPostData); safecall;
    procedure OutputDown(const Data: IPostData); safecall;
    procedure OutputDummyOp(const Data: IPostData); safecall;
    procedure OutputEndSub(const Data: IPostData); safecall;
    procedure OutputFeed(const Data: IPostData); safecall;
    procedure OutputFileLeadingLines(const Data: IPostData); safecall;
    procedure OutputFileTrailingLines(const Data: IPostData); safecall;
    procedure OutputFirstHoleSub(const Data: IPostData); safecall;
    procedure OutputLatheCycle(const Data: IPostData); safecall;
    procedure OutputLatheFeed(const Data: IPostData); safecall;
    procedure OutputLatheRapid(const Data: IPostData); safecall;
    procedure OutputMoveClamp(const Data: IPostData); safecall;
    procedure OutputMoveMaterial(const Data: IPostData); safecall;
    procedure OutputNextHoleSub(const Data: IPostData); safecall;
    procedure OutputOriginShift(const Data: IPostData); safecall;
    procedure OutputProgramLeadingLines(const Data: IPostData); safecall;
    procedure OutputProgramTrailingLines(const Data: IPostData); safecall;
    procedure OutputRapid(const Data: IPostData); safecall;
    procedure OutputSawCycle(const Data: IPostData); safecall;
    procedure OutputSelectLatheTool(const Data: IPostData); safecall;
    procedure OutputSelectTool(const Data: IPostData); safecall;
    procedure OutputSelectToolAndWorkPlane(const Data: IPostData); safecall;
    procedure OutputSelectWorkPlane(const Data: IPostData); safecall;
    procedure OutputSetSyncPoint(const Data: IPostData); safecall;
    procedure OutputStop(const Data: IPostData); safecall;
    procedure OutputThread(const Data: IPostData); safecall;
    procedure OutputUp(const Data: IPostData); safecall;
    procedure BeforeOutputNc(const Data: IEventDataFileName); safecall;
    procedure BeforeOutputNcDialogBox(const Data: IEventData); safecall;
    procedure BeforeCreateAnyNc(const Data: IEventData); safecall;
  end;

// *********************************************************************//
// DispIntf:  IAddInPostInterfaceEventsDisp
// Flags:     (4544) Dual NonExtensible OleAutomation Dispatchable
// GUID:      {5F114C37-7162-4769-ABED-35F02A4AC192}
// *********************************************************************//
  IAddInPostInterfaceEventsDisp = dispinterface
    ['{5F114C37-7162-4769-ABED-35F02A4AC192}']
    procedure AfterCreateNc; dispid 1610743808;
    procedure AfterOpenPost(const config: IPostConfigure); dispid 1610743809;
    procedure AfterOutputNc(const FileName: WideString); dispid 1610743810;
    procedure AfterPostSimulation; dispid 1610743811;
    procedure BeforeCreateNc; dispid 1610743812;
    procedure BeforePostSimulation; dispid 1610743813;
    procedure FilterFunction(const Buffer: WideString; const Data: IEventDataText); dispid 1610743814;
    procedure OutputBeginSub(const Data: IPostData); dispid 1610743815;
    procedure OutputCallSub(const Data: IPostData); dispid 1610743816;
    procedure OutputCancelTool(const Data: IPostData); dispid 1610743817;
    procedure OutputCancelOriginShift(const Data: IPostData); dispid 1610743818;
    procedure OutputChangeProgPoint(const Data: IPostData); dispid 1610743819;
    procedure OutputCutAndMoveMaterial(const Data: IPostData); dispid 1610743820;
    procedure OutputCutHoleCycleCancel(const Data: IPostData); dispid 1610743821;
    procedure OutputCutHoleCycleFirstHole(const Data: IPostData); dispid 1610743822;
    procedure OutputCutHoleCycleNextHoles(const Data: IPostData); dispid 1610743823;
    procedure OutputDrillCycleCancel(const Data: IPostData); dispid 1610743824;
    procedure OutputDrillCycleFirstHole(const Data: IPostData); dispid 1610743825;
    procedure OutputDrillCycleNextHoles(const Data: IPostData); dispid 1610743826;
    procedure OutputDrillCycleSubParameters(const Data: IPostData); dispid 1610743827;
    procedure OutputDown(const Data: IPostData); dispid 1610743828;
    procedure OutputDummyOp(const Data: IPostData); dispid 1610743829;
    procedure OutputEndSub(const Data: IPostData); dispid 1610743830;
    procedure OutputFeed(const Data: IPostData); dispid 1610743831;
    procedure OutputFileLeadingLines(const Data: IPostData); dispid 1610743832;
    procedure OutputFileTrailingLines(const Data: IPostData); dispid 1610743833;
    procedure OutputFirstHoleSub(const Data: IPostData); dispid 1610743834;
    procedure OutputLatheCycle(const Data: IPostData); dispid 1610743835;
    procedure OutputLatheFeed(const Data: IPostData); dispid 1610743836;
    procedure OutputLatheRapid(const Data: IPostData); dispid 1610743837;
    procedure OutputMoveClamp(const Data: IPostData); dispid 1610743838;
    procedure OutputMoveMaterial(const Data: IPostData); dispid 1610743839;
    procedure OutputNextHoleSub(const Data: IPostData); dispid 1610743840;
    procedure OutputOriginShift(const Data: IPostData); dispid 1610743841;
    procedure OutputProgramLeadingLines(const Data: IPostData); dispid 1610743842;
    procedure OutputProgramTrailingLines(const Data: IPostData); dispid 1610743843;
    procedure OutputRapid(const Data: IPostData); dispid 1610743844;
    procedure OutputSawCycle(const Data: IPostData); dispid 1610743845;
    procedure OutputSelectLatheTool(const Data: IPostData); dispid 1610743846;
    procedure OutputSelectTool(const Data: IPostData); dispid 1610743847;
    procedure OutputSelectToolAndWorkPlane(const Data: IPostData); dispid 1610743848;
    procedure OutputSelectWorkPlane(const Data: IPostData); dispid 1610743849;
    procedure OutputSetSyncPoint(const Data: IPostData); dispid 1610743850;
    procedure OutputStop(const Data: IPostData); dispid 1610743851;
    procedure OutputThread(const Data: IPostData); dispid 1610743852;
    procedure OutputUp(const Data: IPostData); dispid 1610743853;
    procedure BeforeOutputNc(const Data: IEventDataFileName); dispid 1610743854;
    procedure BeforeOutputNcDialogBox(const Data: IEventData); dispid 1610743855;
    procedure BeforeCreateAnyNc(const Data: IEventData); dispid 1610743856;
  end;

// *********************************************************************//
// The Class CoDrawing provides a Create and CreateRemote method to          
// create instances of the default interface IDrawing exposed by              
// the CoClass Drawing. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoDrawing = class
    class function Create: IDrawing;
    class function CreateRemote(const MachineName: string): IDrawing;
  end;

// *********************************************************************//
// The Class CoElement provides a Create and CreateRemote method to          
// create instances of the default interface IElement exposed by              
// the CoClass Element. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoElement = class
    class function Create: IElement;
    class function CreateRemote(const MachineName: string): IElement;
  end;

// *********************************************************************//
// The Class CoElements provides a Create and CreateRemote method to          
// create instances of the default interface IElements exposed by              
// the CoClass Elements. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoElements = class
    class function Create: IElements;
    class function CreateRemote(const MachineName: string): IElements;
  end;

// *********************************************************************//
// The Class CoDragEvents provides a Create and CreateRemote method to          
// create instances of the default interface IDragDummy exposed by              
// the CoClass DragEvents. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoDragEvents = class
    class function Create: IDragDummy;
    class function CreateRemote(const MachineName: string): IDragDummy;
  end;

// *********************************************************************//
// The Class CoPath provides a Create and CreateRemote method to          
// create instances of the default interface IPath exposed by              
// the CoClass Path. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoPath = class
    class function Create: IPath;
    class function CreateRemote(const MachineName: string): IPath;
  end;

// *********************************************************************//
// The Class CoPaths provides a Create and CreateRemote method to          
// create instances of the default interface IPaths exposed by              
// the CoClass Paths. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoPaths = class
    class function Create: IPaths;
    class function CreateRemote(const MachineName: string): IPaths;
  end;

// *********************************************************************//
// The Class CoLayer provides a Create and CreateRemote method to          
// create instances of the default interface ILayer exposed by              
// the CoClass Layer. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoLayer = class
    class function Create: ILayer;
    class function CreateRemote(const MachineName: string): ILayer;
  end;

// *********************************************************************//
// The Class CoLayers provides a Create and CreateRemote method to          
// create instances of the default interface ILayers exposed by              
// the CoClass Layers. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoLayers = class
    class function Create: ILayers;
    class function CreateRemote(const MachineName: string): ILayers;
  end;

// *********************************************************************//
// The Class CoWorkPlane provides a Create and CreateRemote method to          
// create instances of the default interface IWorkPlane exposed by              
// the CoClass WorkPlane. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoWorkPlane = class
    class function Create: IWorkPlane;
    class function CreateRemote(const MachineName: string): IWorkPlane;
  end;

// *********************************************************************//
// The Class CoWorkPlanes provides a Create and CreateRemote method to          
// create instances of the default interface IWorkPlanes exposed by              
// the CoClass WorkPlanes. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoWorkPlanes = class
    class function Create: IWorkPlanes;
    class function CreateRemote(const MachineName: string): IWorkPlanes;
  end;

// *********************************************************************//
// The Class CoCircleProperties provides a Create and CreateRemote method to          
// create instances of the default interface ICircleProperties exposed by              
// the CoClass CircleProperties. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoCircleProperties = class
    class function Create: ICircleProperties;
    class function CreateRemote(const MachineName: string): ICircleProperties;
  end;

// *********************************************************************//
// The Class CoGeo2D provides a Create and CreateRemote method to          
// create instances of the default interface IGeo2D exposed by              
// the CoClass Geo2D. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoGeo2D = class
    class function Create: IGeo2D;
    class function CreateRemote(const MachineName: string): IGeo2D;
  end;

// *********************************************************************//
// The Class CoGeoCad provides a Create and CreateRemote method to          
// create instances of the default interface IGeoCad exposed by              
// the CoClass GeoCad. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoGeoCad = class
    class function Create: IGeoCad;
    class function CreateRemote(const MachineName: string): IGeoCad;
  end;

// *********************************************************************//
// The Class CoPolyLine provides a Create and CreateRemote method to          
// create instances of the default interface IPolyLine exposed by              
// the CoClass PolyLine. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoPolyLine = class
    class function Create: IPolyLine;
    class function CreateRemote(const MachineName: string): IPolyLine;
  end;

// *********************************************************************//
// The Class CoMaterial provides a Create and CreateRemote method to          
// create instances of the default interface IMaterial exposed by              
// the CoClass Material. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoMaterial = class
    class function Create: IMaterial;
    class function CreateRemote(const MachineName: string): IMaterial;
  end;

// *********************************************************************//
// The Class CoMaterials provides a Create and CreateRemote method to          
// create instances of the default interface IMaterials exposed by              
// the CoClass Materials. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoMaterials = class
    class function Create: IMaterials;
    class function CreateRemote(const MachineName: string): IMaterials;
  end;

// *********************************************************************//
// The Class CoCadInputSettings provides a Create and CreateRemote method to          
// create instances of the default interface ICadInputSettings exposed by              
// the CoClass CadInputSettings. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoCadInputSettings = class
    class function Create: ICadInputSettings;
    class function CreateRemote(const MachineName: string): ICadInputSettings;
  end;

// *********************************************************************//
// The Class CoSpline provides a Create and CreateRemote method to          
// create instances of the default interface ISpline exposed by              
// the CoClass Spline. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoSpline = class
    class function Create: ISpline;
    class function CreateRemote(const MachineName: string): ISpline;
  end;

// *********************************************************************//
// The Class CoSurface provides a Create and CreateRemote method to          
// create instances of the default interface ISurface exposed by              
// the CoClass Surface. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoSurface = class
    class function Create: ISurface;
    class function CreateRemote(const MachineName: string): ISurface;
  end;

// *********************************************************************//
// The Class CoDimension provides a Create and CreateRemote method to          
// create instances of the default interface IDimension exposed by              
// the CoClass Dimension. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoDimension = class
    class function Create: IDimension;
    class function CreateRemote(const MachineName: string): IDimension;
  end;

// *********************************************************************//
// The Class CoFrame provides a Create and CreateRemote method to          
// create instances of the default interface IFrame exposed by              
// the CoClass Frame. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoFrame = class
    class function Create: IFrame;
    class function CreateRemote(const MachineName: string): IFrame;
  end;

// *********************************************************************//
// The Class CoRectangleProperties provides a Create and CreateRemote method to          
// create instances of the default interface IRectangleProperties exposed by              
// the CoClass RectangleProperties. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoRectangleProperties = class
    class function Create: IRectangleProperties;
    class function CreateRemote(const MachineName: string): IRectangleProperties;
  end;

// *********************************************************************//
// The Class CoMillTool provides a Create and CreateRemote method to          
// create instances of the default interface IMillTool exposed by              
// the CoClass MillTool. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoMillTool = class
    class function Create: IMillTool;
    class function CreateRemote(const MachineName: string): IMillTool;
  end;

// *********************************************************************//
// The Class CoMillData provides a Create and CreateRemote method to          
// create instances of the default interface IMillData exposed by              
// the CoClass MillData. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoMillData = class
    class function Create: IMillData;
    class function CreateRemote(const MachineName: string): IMillData;
  end;

// *********************************************************************//
// The Class CoWireData provides a Create and CreateRemote method to          
// create instances of the default interface IWireData exposed by              
// the CoClass WireData. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoWireData = class
    class function Create: IWireData;
    class function CreateRemote(const MachineName: string): IWireData;
  end;

// *********************************************************************//
// The Class CoTurnData provides a Create and CreateRemote method to          
// create instances of the default interface ITurnData exposed by              
// the CoClass TurnData. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoTurnData = class
    class function Create: ITurnData;
    class function CreateRemote(const MachineName: string): ITurnData;
  end;

// *********************************************************************//
// The Class CoLaserData provides a Create and CreateRemote method to          
// create instances of the default interface ILaserData exposed by              
// the CoClass LaserData. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoLaserData = class
    class function Create: ILaserData;
    class function CreateRemote(const MachineName: string): ILaserData;
  end;

// *********************************************************************//
// The Class CoMillManualToolPath provides a Create and CreateRemote method to          
// create instances of the default interface IMillManualToolPath exposed by              
// the CoClass MillManualToolPath. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoMillManualToolPath = class
    class function Create: IMillManualToolPath;
    class function CreateRemote(const MachineName: string): IMillManualToolPath;
  end;

// *********************************************************************//
// The Class CoOperation provides a Create and CreateRemote method to          
// create instances of the default interface IOperation exposed by              
// the CoClass Operation. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoOperation = class
    class function Create: IOperation;
    class function CreateRemote(const MachineName: string): IOperation;
  end;

// *********************************************************************//
// The Class CoOperations provides a Create and CreateRemote method to          
// create instances of the default interface IOperations exposed by              
// the CoClass Operations. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoOperations = class
    class function Create: IOperations;
    class function CreateRemote(const MachineName: string): IOperations;
  end;

// *********************************************************************//
// The Class CoSubOperation provides a Create and CreateRemote method to          
// create instances of the default interface ISubOperation exposed by              
// the CoClass SubOperation. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoSubOperation = class
    class function Create: ISubOperation;
    class function CreateRemote(const MachineName: string): ISubOperation;
  end;

// *********************************************************************//
// The Class CoSubOperations provides a Create and CreateRemote method to          
// create instances of the default interface ISubOperations exposed by              
// the CoClass SubOperations. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoSubOperations = class
    class function Create: ISubOperations;
    class function CreateRemote(const MachineName: string): ISubOperations;
  end;

// *********************************************************************//
// The Class CoDrawingOptions provides a Create and CreateRemote method to          
// create instances of the default interface IDrawingOptions exposed by              
// the CoClass DrawingOptions. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoDrawingOptions = class
    class function Create: IDrawingOptions;
    class function CreateRemote(const MachineName: string): IDrawingOptions;
  end;

// *********************************************************************//
// The Class CoFastGeometry provides a Create and CreateRemote method to          
// create instances of the default interface IFastGeometry exposed by              
// the CoClass FastGeometry. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoFastGeometry = class
    class function Create: IFastGeometry;
    class function CreateRemote(const MachineName: string): IFastGeometry;
  end;

// *********************************************************************//
// The Class CoSplines provides a Create and CreateRemote method to          
// create instances of the default interface ISplines exposed by              
// the CoClass Splines. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoSplines = class
    class function Create: ISplines;
    class function CreateRemote(const MachineName: string): ISplines;
  end;

// *********************************************************************//
// The Class CoSurfaces provides a Create and CreateRemote method to          
// create instances of the default interface ISurfaces exposed by              
// the CoClass Surfaces. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoSurfaces = class
    class function Create: ISurfaces;
    class function CreateRemote(const MachineName: string): ISurfaces;
  end;

// *********************************************************************//
// The Class CoTrimBoundary provides a Create and CreateRemote method to          
// create instances of the default interface ITrimBoundary exposed by              
// the CoClass TrimBoundary. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoTrimBoundary = class
    class function Create: ITrimBoundary;
    class function CreateRemote(const MachineName: string): ITrimBoundary;
  end;

// *********************************************************************//
// The Class CoTrimBoundarys provides a Create and CreateRemote method to          
// create instances of the default interface ITrimBoundarys exposed by              
// the CoClass TrimBoundarys. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoTrimBoundarys = class
    class function Create: ITrimBoundarys;
    class function CreateRemote(const MachineName: string): ITrimBoundarys;
  end;

// *********************************************************************//
// The Class CoText provides a Create and CreateRemote method to          
// create instances of the default interface IText exposed by              
// the CoClass Text. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoText = class
    class function Create: IText;
    class function CreateRemote(const MachineName: string): IText;
  end;

// *********************************************************************//
// The Class CoTexts provides a Create and CreateRemote method to          
// create instances of the default interface ITexts exposed by              
// the CoClass Texts. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoTexts = class
    class function Create: ITexts;
    class function CreateRemote(const MachineName: string): ITexts;
  end;

// *********************************************************************//
// The Class CoTextLine provides a Create and CreateRemote method to          
// create instances of the default interface ITextLine exposed by              
// the CoClass TextLine. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoTextLine = class
    class function Create: ITextLine;
    class function CreateRemote(const MachineName: string): ITextLine;
  end;

// *********************************************************************//
// The Class CoTextLines provides a Create and CreateRemote method to          
// create instances of the default interface ITextLines exposed by              
// the CoClass TextLines. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoTextLines = class
    class function Create: ITextLines;
    class function CreateRemote(const MachineName: string): ITextLines;
  end;

// *********************************************************************//
// The Class CoTurnProgrammingPoint provides a Create and CreateRemote method to          
// create instances of the default interface ITurnProgrammingPoint exposed by              
// the CoClass TurnProgrammingPoint. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoTurnProgrammingPoint = class
    class function Create: ITurnProgrammingPoint;
    class function CreateRemote(const MachineName: string): ITurnProgrammingPoint;
  end;

// *********************************************************************//
// The Class CoTurnProgrammingPoints provides a Create and CreateRemote method to          
// create instances of the default interface ITurnProgrammingPoints exposed by              
// the CoClass TurnProgrammingPoints. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoTurnProgrammingPoints = class
    class function Create: ITurnProgrammingPoints;
    class function CreateRemote(const MachineName: string): ITurnProgrammingPoints;
  end;

// *********************************************************************//
// The Class CoMachiningDefaults provides a Create and CreateRemote method to          
// create instances of the default interface IMachiningDefaults exposed by              
// the CoClass MachiningDefaults. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoMachiningDefaults = class
    class function Create: IMachiningDefaults;
    class function CreateRemote(const MachineName: string): IMachiningDefaults;
  end;

// *********************************************************************//
// The Class CoTurnThreadData provides a Create and CreateRemote method to          
// create instances of the default interface ITurnThreadData exposed by              
// the CoClass TurnThreadData. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoTurnThreadData = class
    class function Create: ITurnThreadData;
    class function CreateRemote(const MachineName: string): ITurnThreadData;
  end;

// *********************************************************************//
// The Class CoThreadDefinition provides a Create and CreateRemote method to          
// create instances of the default interface IThreadDefinition exposed by              
// the CoClass ThreadDefinition. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoThreadDefinition = class
    class function Create: IThreadDefinition;
    class function CreateRemote(const MachineName: string): IThreadDefinition;
  end;

// *********************************************************************//
// The Class CoTurnManualToolPath provides a Create and CreateRemote method to          
// create instances of the default interface ITurnManualToolPath exposed by              
// the CoClass TurnManualToolPath. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoTurnManualToolPath = class
    class function Create: ITurnManualToolPath;
    class function CreateRemote(const MachineName: string): ITurnManualToolPath;
  end;

// *********************************************************************//
// The Class CoMillSubStyle provides a Create and CreateRemote method to          
// create instances of the default interface IMillSubStyle exposed by              
// the CoClass MillSubStyle. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoMillSubStyle = class
    class function Create: IMillSubStyle;
    class function CreateRemote(const MachineName: string): IMillSubStyle;
  end;

// *********************************************************************//
// The Class CoMillSubStyles provides a Create and CreateRemote method to          
// create instances of the default interface IMillSubStyles exposed by              
// the CoClass MillSubStyles. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoMillSubStyles = class
    class function Create: IMillSubStyles;
    class function CreateRemote(const MachineName: string): IMillSubStyles;
  end;

// *********************************************************************//
// The Class CoMillStyle provides a Create and CreateRemote method to          
// create instances of the default interface IMillStyle exposed by              
// the CoClass MillStyle. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoMillStyle = class
    class function Create: IMillStyle;
    class function CreateRemote(const MachineName: string): IMillStyle;
  end;

// *********************************************************************//
// The Class CoMillStyles provides a Create and CreateRemote method to          
// create instances of the default interface IMillStyles exposed by              
// the CoClass MillStyles. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoMillStyles = class
    class function Create: IMillStyles;
    class function CreateRemote(const MachineName: string): IMillStyles;
  end;

// *********************************************************************//
// The Class CoLeadData provides a Create and CreateRemote method to          
// create instances of the default interface ILeadData exposed by              
// the CoClass LeadData. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoLeadData = class
    class function Create: ILeadData;
    class function CreateRemote(const MachineName: string): ILeadData;
  end;

// *********************************************************************//
// The Class CoViewWindow provides a Create and CreateRemote method to          
// create instances of the default interface IViewWindow exposed by              
// the CoClass ViewWindow. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoViewWindow = class
    class function Create: IViewWindow;
    class function CreateRemote(const MachineName: string): IViewWindow;
  end;

// *********************************************************************//
// The Class CoViewWindows provides a Create and CreateRemote method to          
// create instances of the default interface IViewWindows exposed by              
// the CoClass ViewWindows. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoViewWindows = class
    class function Create: IViewWindows;
    class function CreateRemote(const MachineName: string): IViewWindows;
  end;

// *********************************************************************//
// The Class CoPostData provides a Create and CreateRemote method to          
// create instances of the default interface IPostData exposed by              
// the CoClass PostData. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoPostData = class
    class function Create: IPostData;
    class function CreateRemote(const MachineName: string): IPostData;
  end;

// *********************************************************************//
// The Class CoPostVariables provides a Create and CreateRemote method to          
// create instances of the default interface IPostVariables exposed by              
// the CoClass PostVariables. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoPostVariables = class
    class function Create: IPostVariables;
    class function CreateRemote(const MachineName: string): IPostVariables;
  end;

// *********************************************************************//
// The Class CoPostConfigure provides a Create and CreateRemote method to          
// create instances of the default interface IPostConfigure exposed by              
// the CoClass PostConfigure. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoPostConfigure = class
    class function Create: IPostConfigure;
    class function CreateRemote(const MachineName: string): IPostConfigure;
  end;

// *********************************************************************//
// The Class CoPostFormat provides a Create and CreateRemote method to          
// create instances of the default interface IPostFormat exposed by              
// the CoClass PostFormat. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoPostFormat = class
    class function Create: IPostFormat;
    class function CreateRemote(const MachineName: string): IPostFormat;
  end;

// *********************************************************************//
// The Class CoPostUserVariable provides a Create and CreateRemote method to          
// create instances of the default interface IPostUserVariable exposed by              
// the CoClass PostUserVariable. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoPostUserVariable = class
    class function Create: IPostUserVariable;
    class function CreateRemote(const MachineName: string): IPostUserVariable;
  end;

// *********************************************************************//
// The Class CoPostArrayVariables provides a Create and CreateRemote method to          
// create instances of the default interface IPostArrayVariables exposed by              
// the CoClass PostArrayVariables. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoPostArrayVariables = class
    class function Create: IPostArrayVariables;
    class function CreateRemote(const MachineName: string): IPostArrayVariables;
  end;

// *********************************************************************//
// The Class CoPostSimulation provides a Create and CreateRemote method to          
// create instances of the default interface IPostSimulation exposed by              
// the CoClass PostSimulation. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoPostSimulation = class
    class function Create: IPostSimulation;
    class function CreateRemote(const MachineName: string): IPostSimulation;
  end;

// *********************************************************************//
// The Class CoLaserManualToolPath provides a Create and CreateRemote method to          
// create instances of the default interface ILaserManualToolPath exposed by              
// the CoClass LaserManualToolPath. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoLaserManualToolPath = class
    class function Create: ILaserManualToolPath;
    class function CreateRemote(const MachineName: string): ILaserManualToolPath;
  end;

// *********************************************************************//
// The Class CoClamp provides a Create and CreateRemote method to          
// create instances of the default interface IClamp exposed by              
// the CoClass Clamp. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoClamp = class
    class function Create: IClamp;
    class function CreateRemote(const MachineName: string): IClamp;
  end;

// *********************************************************************//
// The Class CoClamps provides a Create and CreateRemote method to          
// create instances of the default interface IClamps exposed by              
// the CoClass Clamps. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoClamps = class
    class function Create: IClamps;
    class function CreateRemote(const MachineName: string): IClamps;
  end;

// *********************************************************************//
// The Class CoSolidPart provides a Create and CreateRemote method to          
// create instances of the default interface ISolidPart exposed by              
// the CoClass SolidPart. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoSolidPart = class
    class function Create: ISolidPart;
    class function CreateRemote(const MachineName: string): ISolidPart;
  end;

// *********************************************************************//
// The Class CoSolidParts provides a Create and CreateRemote method to          
// create instances of the default interface ISolidParts exposed by              
// the CoClass SolidParts. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoSolidParts = class
    class function Create: ISolidParts;
    class function CreateRemote(const MachineName: string): ISolidParts;
  end;

// *********************************************************************//
// The Class CoWorkpiece provides a Create and CreateRemote method to          
// create instances of the default interface IWorkpiece exposed by              
// the CoClass Workpiece. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoWorkpiece = class
    class function Create: IWorkpiece;
    class function CreateRemote(const MachineName: string): IWorkpiece;
  end;

// *********************************************************************//
// The Class CoWorkpieces provides a Create and CreateRemote method to          
// create instances of the default interface IWorkpieces exposed by              
// the CoClass Workpieces. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoWorkpieces = class
    class function Create: IWorkpieces;
    class function CreateRemote(const MachineName: string): IWorkpieces;
  end;

// *********************************************************************//
// The Class CoVersionInformation provides a Create and CreateRemote method to          
// create instances of the default interface IVersionInformation exposed by              
// the CoClass VersionInformation. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoVersionInformation = class
    class function Create: IVersionInformation;
    class function CreateRemote(const MachineName: string): IVersionInformation;
  end;

// *********************************************************************//
// The Class CoLicense provides a Create and CreateRemote method to          
// create instances of the default interface ILicense exposed by              
// the CoClass License. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoLicense = class
    class function Create: ILicense;
    class function CreateRemote(const MachineName: string): ILicense;
  end;

// *********************************************************************//
// The Class CoMachineConfiguration provides a Create and CreateRemote method to          
// create instances of the default interface IMachineConfiguration exposed by              
// the CoClass MachineConfiguration. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoMachineConfiguration = class
    class function Create: IMachineConfiguration;
    class function CreateRemote(const MachineName: string): IMachineConfiguration;
  end;

// *********************************************************************//
// The Class CoMachineComponent provides a Create and CreateRemote method to          
// create instances of the default interface IMachineComponent exposed by              
// the CoClass MachineComponent. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoMachineComponent = class
    class function Create: IMachineComponent;
    class function CreateRemote(const MachineName: string): IMachineComponent;
  end;

// *********************************************************************//
// The Class CoMachineComponents provides a Create and CreateRemote method to          
// create instances of the default interface IMachineComponents exposed by              
// the CoClass MachineComponents. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoMachineComponents = class
    class function Create: IMachineComponents;
    class function CreateRemote(const MachineName: string): IMachineComponents;
  end;

// *********************************************************************//
// The Class CoSnapData provides a Create and CreateRemote method to          
// create instances of the default interface ISnapData exposed by              
// the CoClass SnapData. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoSnapData = class
    class function Create: ISnapData;
    class function CreateRemote(const MachineName: string): ISnapData;
  end;

// *********************************************************************//
// The Class CoV75AcamRouter provides a Create and CreateRemote method to          
// create instances of the default interface IV75Acam exposed by              
// the CoClass V75AcamRouter. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoV75AcamRouter = class
    class function Create: IV75Acam;
    class function CreateRemote(const MachineName: string): IV75Acam;
  end;

// *********************************************************************//
// The Class CoV75AcamMill provides a Create and CreateRemote method to          
// create instances of the default interface IV75Acam exposed by              
// the CoClass V75AcamMill. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoV75AcamMill = class
    class function Create: IV75Acam;
    class function CreateRemote(const MachineName: string): IV75Acam;
  end;

// *********************************************************************//
// The Class CoV75AcamTurning provides a Create and CreateRemote method to          
// create instances of the default interface IV75Acam exposed by              
// the CoClass V75AcamTurning. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoV75AcamTurning = class
    class function Create: IV75Acam;
    class function CreateRemote(const MachineName: string): IV75Acam;
  end;

// *********************************************************************//
// The Class CoV75AcamMarble provides a Create and CreateRemote method to          
// create instances of the default interface IV75Acam exposed by              
// the CoClass V75AcamMarble. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoV75AcamMarble = class
    class function Create: IV75Acam;
    class function CreateRemote(const MachineName: string): IV75Acam;
  end;

// *********************************************************************//
// The Class CoV75AcamLaser provides a Create and CreateRemote method to          
// create instances of the default interface IV75Acam exposed by              
// the CoClass V75AcamLaser. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoV75AcamLaser = class
    class function Create: IV75Acam;
    class function CreateRemote(const MachineName: string): IV75Acam;
  end;

// *********************************************************************//
// The Class CoV75AcamWire provides a Create and CreateRemote method to          
// create instances of the default interface IV75Acam exposed by              
// the CoClass V75AcamWire. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoV75AcamWire = class
    class function Create: IV75Acam;
    class function CreateRemote(const MachineName: string): IV75Acam;
  end;

// *********************************************************************//
// The Class CoV75AcamProutaps provides a Create and CreateRemote method to          
// create instances of the default interface IV75Acam exposed by              
// the CoClass V75AcamProutaps. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoV75AcamProutaps = class
    class function Create: IV75Acam;
    class function CreateRemote(const MachineName: string): IV75Acam;
  end;

// *********************************************************************//
// The Class CoV75AcamCADExpress provides a Create and CreateRemote method to          
// create instances of the default interface IV75Acam exposed by              
// the CoClass V75AcamCADExpress. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoV75AcamCADExpress = class
    class function Create: IV75Acam;
    class function CreateRemote(const MachineName: string): IV75Acam;
  end;

// *********************************************************************//
// The Class CoGeoBitmap provides a Create and CreateRemote method to          
// create instances of the default interface IGeoBitmap exposed by              
// the CoClass GeoBitmap. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoGeoBitmap = class
    class function Create: IGeoBitmap;
    class function CreateRemote(const MachineName: string): IGeoBitmap;
  end;

// *********************************************************************//
// The Class CoLatheMachineConfiguration provides a Create and CreateRemote method to          
// create instances of the default interface ILatheMachineConfiguration exposed by              
// the CoClass LatheMachineConfiguration. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoLatheMachineConfiguration = class
    class function Create: ILatheMachineConfiguration;
    class function CreateRemote(const MachineName: string): ILatheMachineConfiguration;
  end;

// *********************************************************************//
// The Class CoMillDataMachiningEngine provides a Create and CreateRemote method to          
// create instances of the default interface IMillDataMachiningEngine exposed by              
// the CoClass MillDataMachiningEngine. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoMillDataMachiningEngine = class
    class function Create: IMillDataMachiningEngine;
    class function CreateRemote(const MachineName: string): IMillDataMachiningEngine;
  end;

// *********************************************************************//
// The Class CoR2V provides a Create and CreateRemote method to          
// create instances of the default interface IR2V exposed by              
// the CoClass R2V. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoR2V = class
    class function Create: IR2V;
    class function CreateRemote(const MachineName: string): IR2V;
  end;

// *********************************************************************//
// The Class CoTurnGrooveData provides a Create and CreateRemote method to          
// create instances of the default interface ITurnGrooveData exposed by              
// the CoClass TurnGrooveData. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoTurnGrooveData = class
    class function Create: ITurnGrooveData;
    class function CreateRemote(const MachineName: string): ITurnGrooveData;
  end;

// *********************************************************************//
// The Class CoTurnGrooveFinishData provides a Create and CreateRemote method to          
// create instances of the default interface ITurnGrooveFinishData exposed by              
// the CoClass TurnGrooveFinishData. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoTurnGrooveFinishData = class
    class function Create: ITurnGrooveFinishData;
    class function CreateRemote(const MachineName: string): ITurnGrooveFinishData;
  end;

// *********************************************************************//
// The Class CoUncopyableAttribute provides a Create and CreateRemote method to          
// create instances of the default interface IUncopyableAttribute exposed by              
// the CoClass UncopyableAttribute. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoUncopyableAttribute = class
    class function Create: IUncopyableAttribute;
    class function CreateRemote(const MachineName: string): IUncopyableAttribute;
  end;

// *********************************************************************//
// The Class CoAlphacamObjects provides a Create and CreateRemote method to          
// create instances of the default interface IAlphacamObjects exposed by              
// the CoClass AlphacamObjects. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoAlphacamObjects = class
    class function Create: IAlphacamObjects;
    class function CreateRemote(const MachineName: string): IAlphacamObjects;
  end;

// *********************************************************************//
// The Class CoLeadData3D provides a Create and CreateRemote method to          
// create instances of the default interface ILeadData3D exposed by              
// the CoClass LeadData3D. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoLeadData3D = class
    class function Create: ILeadData3D;
    class function CreateRemote(const MachineName: string): ILeadData3D;
  end;

// *********************************************************************//
// The Class CoCommandItem provides a Create and CreateRemote method to          
// create instances of the default interface ICommandItem exposed by              
// the CoClass CommandItem. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoCommandItem = class
    class function Create: ICommandItem;
    class function CreateRemote(const MachineName: string): ICommandItem;
  end;

// *********************************************************************//
// The Class CoDrawings provides a Create and CreateRemote method to          
// create instances of the default interface IDrawings exposed by              
// the CoClass Drawings. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoDrawings = class
    class function Create: IDrawings;
    class function CreateRemote(const MachineName: string): IDrawings;
  end;

// *********************************************************************//
// The Class CoAPTTool provides a Create and CreateRemote method to          
// create instances of the default interface IAPTTool exposed by              
// the CoClass APTTool. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoAPTTool = class
    class function Create: IAPTTool;
    class function CreateRemote(const MachineName: string): IAPTTool;
  end;

// *********************************************************************//
// The Class CoShadedBall provides a Create and CreateRemote method to          
// create instances of the default interface IShadedBall exposed by              
// the CoClass ShadedBall. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoShadedBall = class
    class function Create: IShadedBall;
    class function CreateRemote(const MachineName: string): IShadedBall;
  end;

// *********************************************************************//
// The Class CoWheelCutData provides a Create and CreateRemote method to          
// create instances of the default interface IWheelCutData exposed by              
// the CoClass WheelCutData. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoWheelCutData = class
    class function Create: IWheelCutData;
    class function CreateRemote(const MachineName: string): IWheelCutData;
  end;

// *********************************************************************//
// The Class CoCut2GeosData provides a Create and CreateRemote method to          
// create instances of the default interface ICut2GeosData exposed by              
// the CoClass Cut2GeosData. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoCut2GeosData = class
    class function Create: ICut2GeosData;
    class function CreateRemote(const MachineName: string): ICut2GeosData;
  end;

// *********************************************************************//
// The Class CoToolInTurret provides a Create and CreateRemote method to          
// create instances of the default interface IToolInTurret exposed by              
// the CoClass ToolInTurret. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoToolInTurret = class
    class function Create: IToolInTurret;
    class function CreateRemote(const MachineName: string): IToolInTurret;
  end;

// *********************************************************************//
// The Class CoToolInTurrets provides a Create and CreateRemote method to          
// create instances of the default interface IToolInTurrets exposed by              
// the CoClass ToolInTurrets. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoToolInTurrets = class
    class function Create: IToolInTurrets;
    class function CreateRemote(const MachineName: string): IToolInTurrets;
  end;

// *********************************************************************//
// The Class CoToolTurret provides a Create and CreateRemote method to          
// create instances of the default interface IToolTurret exposed by              
// the CoClass ToolTurret. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoToolTurret = class
    class function Create: IToolTurret;
    class function CreateRemote(const MachineName: string): IToolTurret;
  end;

// *********************************************************************//
// The Class CoToolTurrets provides a Create and CreateRemote method to          
// create instances of the default interface IToolTurrets exposed by              
// the CoClass ToolTurrets. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoToolTurrets = class
    class function Create: IToolTurrets;
    class function CreateRemote(const MachineName: string): IToolTurrets;
  end;

// *********************************************************************//
// The Class CoWheelCutSurfaceData provides a Create and CreateRemote method to          
// create instances of the default interface IWheelCutSurfaceData exposed by              
// the CoClass WheelCutSurfaceData. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoWheelCutSurfaceData = class
    class function Create: IWheelCutSurfaceData;
    class function CreateRemote(const MachineName: string): IWheelCutSurfaceData;
  end;

// *********************************************************************//
// The Class CoMultiDrillUnit provides a Create and CreateRemote method to          
// create instances of the default interface IMultiDrillUnit exposed by              
// the CoClass MultiDrillUnit. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoMultiDrillUnit = class
    class function Create: IMultiDrillUnit;
    class function CreateRemote(const MachineName: string): IMultiDrillUnit;
  end;

// *********************************************************************//
// The Class CoMDUToolStation provides a Create and CreateRemote method to          
// create instances of the default interface IMDUToolStation exposed by              
// the CoClass MDUToolStation. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoMDUToolStation = class
    class function Create: IMDUToolStation;
    class function CreateRemote(const MachineName: string): IMDUToolStation;
  end;

// *********************************************************************//
// The Class CoMDUToolStations provides a Create and CreateRemote method to          
// create instances of the default interface IMDUToolStations exposed by              
// the CoClass MDUToolStations. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoMDUToolStations = class
    class function Create: IMDUToolStations;
    class function CreateRemote(const MachineName: string): IMDUToolStations;
  end;

// *********************************************************************//
// The Class CoMDUToolLocationPoint provides a Create and CreateRemote method to          
// create instances of the default interface IMDUToolLocationPoint exposed by              
// the CoClass MDUToolLocationPoint. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoMDUToolLocationPoint = class
    class function Create: IMDUToolLocationPoint;
    class function CreateRemote(const MachineName: string): IMDUToolLocationPoint;
  end;

// *********************************************************************//
// The Class CoMDUToolLocationPoints provides a Create and CreateRemote method to          
// create instances of the default interface IMDUToolLocationPoints exposed by              
// the CoClass MDUToolLocationPoints. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoMDUToolLocationPoints = class
    class function Create: IMDUToolLocationPoints;
    class function CreateRemote(const MachineName: string): IMDUToolLocationPoints;
  end;

// *********************************************************************//
// The Class CoTagData provides a Create and CreateRemote method to          
// create instances of the default interface ITagData exposed by              
// the CoClass TagData. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoTagData = class
    class function Create: ITagData;
    class function CreateRemote(const MachineName: string): ITagData;
  end;

// *********************************************************************//
// The Class CoParametricSketch provides a Create and CreateRemote method to          
// create instances of the default interface IParametricSketch exposed by              
// the CoClass ParametricSketch. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoParametricSketch = class
    class function Create: IParametricSketch;
    class function CreateRemote(const MachineName: string): IParametricSketch;
  end;

// *********************************************************************//
// The Class CoAddInInterface provides a Create and CreateRemote method to          
// create instances of the default interface IAddInInterface exposed by              
// the CoClass AddInInterface. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoAddInInterface = class
    class function Create: IAddInInterface;
    class function CreateRemote(const MachineName: string): IAddInInterface;
  end;

// *********************************************************************//
// The Class CoAddInNotifications provides a Create and CreateRemote method to          
// create instances of the default interface IAddInNotifications exposed by              
// the CoClass AddInNotifications. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoAddInNotifications = class
    class function Create: IAddInNotifications;
    class function CreateRemote(const MachineName: string): IAddInNotifications;
  end;

// *********************************************************************//
// The Class CoEventData provides a Create and CreateRemote method to          
// create instances of the default interface IEventData exposed by              
// the CoClass EventData. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoEventData = class
    class function Create: IEventData;
    class function CreateRemote(const MachineName: string): IEventData;
  end;

// *********************************************************************//
// The Class CoEventDataFileName provides a Create and CreateRemote method to          
// create instances of the default interface IEventDataFileName exposed by              
// the CoClass EventDataFileName. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoEventDataFileName = class
    class function Create: IEventDataFileName;
    class function CreateRemote(const MachineName: string): IEventDataFileName;
  end;

// *********************************************************************//
// The Class CoEventDataUIVersion provides a Create and CreateRemote method to          
// create instances of the default interface IEventDataUIVersion exposed by              
// the CoClass EventDataUIVersion. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoEventDataUIVersion = class
    class function Create: IEventDataUIVersion;
    class function CreateRemote(const MachineName: string): IEventDataUIVersion;
  end;

// *********************************************************************//
// The Class CoEventDataText provides a Create and CreateRemote method to          
// create instances of the default interface IEventDataText exposed by              
// the CoClass EventDataText. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoEventDataText = class
    class function Create: IEventDataText;
    class function CreateRemote(const MachineName: string): IEventDataText;
  end;

// *********************************************************************//
// The Class CoPathsBuilder provides a Create and CreateRemote method to          
// create instances of the default interface IPathsBuilder exposed by              
// the CoClass PathsBuilder. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoPathsBuilder = class
    class function Create: IPathsBuilder;
    class function CreateRemote(const MachineName: string): IPathsBuilder;
  end;

// *********************************************************************//
// The Class CoApplicationOptions provides a Create and CreateRemote method to          
// create instances of the default interface IApplicationOptions exposed by              
// the CoClass ApplicationOptions. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoApplicationOptions = class
    class function Create: IApplicationOptions;
    class function CreateRemote(const MachineName: string): IApplicationOptions;
  end;

// *********************************************************************//
// The Class CoAddInPostInterface provides a Create and CreateRemote method to          
// create instances of the default interface IAddInPostInterface exposed by              
// the CoClass AddInPostInterface. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoAddInPostInterface = class
    class function Create: IAddInPostInterface;
    class function CreateRemote(const MachineName: string): IAddInPostInterface;
  end;

// *********************************************************************//
// The Class CoApp provides a Create and CreateRemote method to          
// create instances of the default interface IAlphaCamApp exposed by              
// the CoClass App. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoApp = class
    class function Create: IAlphaCamApp;
    class function CreateRemote(const MachineName: string): IAlphaCamApp;
  end;

implementation

uses System.Win.ComObj;

class function CoDrawing.Create: IDrawing;
begin
  Result := CreateComObject(CLASS_Drawing) as IDrawing;
end;

class function CoDrawing.CreateRemote(const MachineName: string): IDrawing;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Drawing) as IDrawing;
end;

class function CoElement.Create: IElement;
begin
  Result := CreateComObject(CLASS_Element) as IElement;
end;

class function CoElement.CreateRemote(const MachineName: string): IElement;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Element) as IElement;
end;

class function CoElements.Create: IElements;
begin
  Result := CreateComObject(CLASS_Elements) as IElements;
end;

class function CoElements.CreateRemote(const MachineName: string): IElements;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Elements) as IElements;
end;

class function CoDragEvents.Create: IDragDummy;
begin
  Result := CreateComObject(CLASS_DragEvents) as IDragDummy;
end;

class function CoDragEvents.CreateRemote(const MachineName: string): IDragDummy;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_DragEvents) as IDragDummy;
end;

class function CoPath.Create: IPath;
begin
  Result := CreateComObject(CLASS_Path) as IPath;
end;

class function CoPath.CreateRemote(const MachineName: string): IPath;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Path) as IPath;
end;

class function CoPaths.Create: IPaths;
begin
  Result := CreateComObject(CLASS_Paths) as IPaths;
end;

class function CoPaths.CreateRemote(const MachineName: string): IPaths;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Paths) as IPaths;
end;

class function CoLayer.Create: ILayer;
begin
  Result := CreateComObject(CLASS_Layer) as ILayer;
end;

class function CoLayer.CreateRemote(const MachineName: string): ILayer;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Layer) as ILayer;
end;

class function CoLayers.Create: ILayers;
begin
  Result := CreateComObject(CLASS_Layers) as ILayers;
end;

class function CoLayers.CreateRemote(const MachineName: string): ILayers;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Layers) as ILayers;
end;

class function CoWorkPlane.Create: IWorkPlane;
begin
  Result := CreateComObject(CLASS_WorkPlane) as IWorkPlane;
end;

class function CoWorkPlane.CreateRemote(const MachineName: string): IWorkPlane;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_WorkPlane) as IWorkPlane;
end;

class function CoWorkPlanes.Create: IWorkPlanes;
begin
  Result := CreateComObject(CLASS_WorkPlanes) as IWorkPlanes;
end;

class function CoWorkPlanes.CreateRemote(const MachineName: string): IWorkPlanes;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_WorkPlanes) as IWorkPlanes;
end;

class function CoCircleProperties.Create: ICircleProperties;
begin
  Result := CreateComObject(CLASS_CircleProperties) as ICircleProperties;
end;

class function CoCircleProperties.CreateRemote(const MachineName: string): ICircleProperties;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_CircleProperties) as ICircleProperties;
end;

class function CoGeo2D.Create: IGeo2D;
begin
  Result := CreateComObject(CLASS_Geo2D) as IGeo2D;
end;

class function CoGeo2D.CreateRemote(const MachineName: string): IGeo2D;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Geo2D) as IGeo2D;
end;

class function CoGeoCad.Create: IGeoCad;
begin
  Result := CreateComObject(CLASS_GeoCad) as IGeoCad;
end;

class function CoGeoCad.CreateRemote(const MachineName: string): IGeoCad;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_GeoCad) as IGeoCad;
end;

class function CoPolyLine.Create: IPolyLine;
begin
  Result := CreateComObject(CLASS_PolyLine) as IPolyLine;
end;

class function CoPolyLine.CreateRemote(const MachineName: string): IPolyLine;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_PolyLine) as IPolyLine;
end;

class function CoMaterial.Create: IMaterial;
begin
  Result := CreateComObject(CLASS_Material) as IMaterial;
end;

class function CoMaterial.CreateRemote(const MachineName: string): IMaterial;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Material) as IMaterial;
end;

class function CoMaterials.Create: IMaterials;
begin
  Result := CreateComObject(CLASS_Materials) as IMaterials;
end;

class function CoMaterials.CreateRemote(const MachineName: string): IMaterials;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Materials) as IMaterials;
end;

class function CoCadInputSettings.Create: ICadInputSettings;
begin
  Result := CreateComObject(CLASS_CadInputSettings) as ICadInputSettings;
end;

class function CoCadInputSettings.CreateRemote(const MachineName: string): ICadInputSettings;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_CadInputSettings) as ICadInputSettings;
end;

class function CoSpline.Create: ISpline;
begin
  Result := CreateComObject(CLASS_Spline) as ISpline;
end;

class function CoSpline.CreateRemote(const MachineName: string): ISpline;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Spline) as ISpline;
end;

class function CoSurface.Create: ISurface;
begin
  Result := CreateComObject(CLASS_Surface) as ISurface;
end;

class function CoSurface.CreateRemote(const MachineName: string): ISurface;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Surface) as ISurface;
end;

class function CoDimension.Create: IDimension;
begin
  Result := CreateComObject(CLASS_Dimension) as IDimension;
end;

class function CoDimension.CreateRemote(const MachineName: string): IDimension;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Dimension) as IDimension;
end;

class function CoFrame.Create: IFrame;
begin
  Result := CreateComObject(CLASS_Frame) as IFrame;
end;

class function CoFrame.CreateRemote(const MachineName: string): IFrame;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Frame) as IFrame;
end;

class function CoRectangleProperties.Create: IRectangleProperties;
begin
  Result := CreateComObject(CLASS_RectangleProperties) as IRectangleProperties;
end;

class function CoRectangleProperties.CreateRemote(const MachineName: string): IRectangleProperties;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_RectangleProperties) as IRectangleProperties;
end;

class function CoMillTool.Create: IMillTool;
begin
  Result := CreateComObject(CLASS_MillTool) as IMillTool;
end;

class function CoMillTool.CreateRemote(const MachineName: string): IMillTool;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_MillTool) as IMillTool;
end;

class function CoMillData.Create: IMillData;
begin
  Result := CreateComObject(CLASS_MillData) as IMillData;
end;

class function CoMillData.CreateRemote(const MachineName: string): IMillData;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_MillData) as IMillData;
end;

class function CoWireData.Create: IWireData;
begin
  Result := CreateComObject(CLASS_WireData) as IWireData;
end;

class function CoWireData.CreateRemote(const MachineName: string): IWireData;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_WireData) as IWireData;
end;

class function CoTurnData.Create: ITurnData;
begin
  Result := CreateComObject(CLASS_TurnData) as ITurnData;
end;

class function CoTurnData.CreateRemote(const MachineName: string): ITurnData;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_TurnData) as ITurnData;
end;

class function CoLaserData.Create: ILaserData;
begin
  Result := CreateComObject(CLASS_LaserData) as ILaserData;
end;

class function CoLaserData.CreateRemote(const MachineName: string): ILaserData;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_LaserData) as ILaserData;
end;

class function CoMillManualToolPath.Create: IMillManualToolPath;
begin
  Result := CreateComObject(CLASS_MillManualToolPath) as IMillManualToolPath;
end;

class function CoMillManualToolPath.CreateRemote(const MachineName: string): IMillManualToolPath;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_MillManualToolPath) as IMillManualToolPath;
end;

class function CoOperation.Create: IOperation;
begin
  Result := CreateComObject(CLASS_Operation) as IOperation;
end;

class function CoOperation.CreateRemote(const MachineName: string): IOperation;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Operation) as IOperation;
end;

class function CoOperations.Create: IOperations;
begin
  Result := CreateComObject(CLASS_Operations) as IOperations;
end;

class function CoOperations.CreateRemote(const MachineName: string): IOperations;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Operations) as IOperations;
end;

class function CoSubOperation.Create: ISubOperation;
begin
  Result := CreateComObject(CLASS_SubOperation) as ISubOperation;
end;

class function CoSubOperation.CreateRemote(const MachineName: string): ISubOperation;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_SubOperation) as ISubOperation;
end;

class function CoSubOperations.Create: ISubOperations;
begin
  Result := CreateComObject(CLASS_SubOperations) as ISubOperations;
end;

class function CoSubOperations.CreateRemote(const MachineName: string): ISubOperations;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_SubOperations) as ISubOperations;
end;

class function CoDrawingOptions.Create: IDrawingOptions;
begin
  Result := CreateComObject(CLASS_DrawingOptions) as IDrawingOptions;
end;

class function CoDrawingOptions.CreateRemote(const MachineName: string): IDrawingOptions;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_DrawingOptions) as IDrawingOptions;
end;

class function CoFastGeometry.Create: IFastGeometry;
begin
  Result := CreateComObject(CLASS_FastGeometry) as IFastGeometry;
end;

class function CoFastGeometry.CreateRemote(const MachineName: string): IFastGeometry;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_FastGeometry) as IFastGeometry;
end;

class function CoSplines.Create: ISplines;
begin
  Result := CreateComObject(CLASS_Splines) as ISplines;
end;

class function CoSplines.CreateRemote(const MachineName: string): ISplines;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Splines) as ISplines;
end;

class function CoSurfaces.Create: ISurfaces;
begin
  Result := CreateComObject(CLASS_Surfaces) as ISurfaces;
end;

class function CoSurfaces.CreateRemote(const MachineName: string): ISurfaces;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Surfaces) as ISurfaces;
end;

class function CoTrimBoundary.Create: ITrimBoundary;
begin
  Result := CreateComObject(CLASS_TrimBoundary) as ITrimBoundary;
end;

class function CoTrimBoundary.CreateRemote(const MachineName: string): ITrimBoundary;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_TrimBoundary) as ITrimBoundary;
end;

class function CoTrimBoundarys.Create: ITrimBoundarys;
begin
  Result := CreateComObject(CLASS_TrimBoundarys) as ITrimBoundarys;
end;

class function CoTrimBoundarys.CreateRemote(const MachineName: string): ITrimBoundarys;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_TrimBoundarys) as ITrimBoundarys;
end;

class function CoText.Create: IText;
begin
  Result := CreateComObject(CLASS_Text) as IText;
end;

class function CoText.CreateRemote(const MachineName: string): IText;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Text) as IText;
end;

class function CoTexts.Create: ITexts;
begin
  Result := CreateComObject(CLASS_Texts) as ITexts;
end;

class function CoTexts.CreateRemote(const MachineName: string): ITexts;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Texts) as ITexts;
end;

class function CoTextLine.Create: ITextLine;
begin
  Result := CreateComObject(CLASS_TextLine) as ITextLine;
end;

class function CoTextLine.CreateRemote(const MachineName: string): ITextLine;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_TextLine) as ITextLine;
end;

class function CoTextLines.Create: ITextLines;
begin
  Result := CreateComObject(CLASS_TextLines) as ITextLines;
end;

class function CoTextLines.CreateRemote(const MachineName: string): ITextLines;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_TextLines) as ITextLines;
end;

class function CoTurnProgrammingPoint.Create: ITurnProgrammingPoint;
begin
  Result := CreateComObject(CLASS_TurnProgrammingPoint) as ITurnProgrammingPoint;
end;

class function CoTurnProgrammingPoint.CreateRemote(const MachineName: string): ITurnProgrammingPoint;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_TurnProgrammingPoint) as ITurnProgrammingPoint;
end;

class function CoTurnProgrammingPoints.Create: ITurnProgrammingPoints;
begin
  Result := CreateComObject(CLASS_TurnProgrammingPoints) as ITurnProgrammingPoints;
end;

class function CoTurnProgrammingPoints.CreateRemote(const MachineName: string): ITurnProgrammingPoints;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_TurnProgrammingPoints) as ITurnProgrammingPoints;
end;

class function CoMachiningDefaults.Create: IMachiningDefaults;
begin
  Result := CreateComObject(CLASS_MachiningDefaults) as IMachiningDefaults;
end;

class function CoMachiningDefaults.CreateRemote(const MachineName: string): IMachiningDefaults;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_MachiningDefaults) as IMachiningDefaults;
end;

class function CoTurnThreadData.Create: ITurnThreadData;
begin
  Result := CreateComObject(CLASS_TurnThreadData) as ITurnThreadData;
end;

class function CoTurnThreadData.CreateRemote(const MachineName: string): ITurnThreadData;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_TurnThreadData) as ITurnThreadData;
end;

class function CoThreadDefinition.Create: IThreadDefinition;
begin
  Result := CreateComObject(CLASS_ThreadDefinition) as IThreadDefinition;
end;

class function CoThreadDefinition.CreateRemote(const MachineName: string): IThreadDefinition;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_ThreadDefinition) as IThreadDefinition;
end;

class function CoTurnManualToolPath.Create: ITurnManualToolPath;
begin
  Result := CreateComObject(CLASS_TurnManualToolPath) as ITurnManualToolPath;
end;

class function CoTurnManualToolPath.CreateRemote(const MachineName: string): ITurnManualToolPath;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_TurnManualToolPath) as ITurnManualToolPath;
end;

class function CoMillSubStyle.Create: IMillSubStyle;
begin
  Result := CreateComObject(CLASS_MillSubStyle) as IMillSubStyle;
end;

class function CoMillSubStyle.CreateRemote(const MachineName: string): IMillSubStyle;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_MillSubStyle) as IMillSubStyle;
end;

class function CoMillSubStyles.Create: IMillSubStyles;
begin
  Result := CreateComObject(CLASS_MillSubStyles) as IMillSubStyles;
end;

class function CoMillSubStyles.CreateRemote(const MachineName: string): IMillSubStyles;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_MillSubStyles) as IMillSubStyles;
end;

class function CoMillStyle.Create: IMillStyle;
begin
  Result := CreateComObject(CLASS_MillStyle) as IMillStyle;
end;

class function CoMillStyle.CreateRemote(const MachineName: string): IMillStyle;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_MillStyle) as IMillStyle;
end;

class function CoMillStyles.Create: IMillStyles;
begin
  Result := CreateComObject(CLASS_MillStyles) as IMillStyles;
end;

class function CoMillStyles.CreateRemote(const MachineName: string): IMillStyles;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_MillStyles) as IMillStyles;
end;

class function CoLeadData.Create: ILeadData;
begin
  Result := CreateComObject(CLASS_LeadData) as ILeadData;
end;

class function CoLeadData.CreateRemote(const MachineName: string): ILeadData;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_LeadData) as ILeadData;
end;

class function CoViewWindow.Create: IViewWindow;
begin
  Result := CreateComObject(CLASS_ViewWindow) as IViewWindow;
end;

class function CoViewWindow.CreateRemote(const MachineName: string): IViewWindow;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_ViewWindow) as IViewWindow;
end;

class function CoViewWindows.Create: IViewWindows;
begin
  Result := CreateComObject(CLASS_ViewWindows) as IViewWindows;
end;

class function CoViewWindows.CreateRemote(const MachineName: string): IViewWindows;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_ViewWindows) as IViewWindows;
end;

class function CoPostData.Create: IPostData;
begin
  Result := CreateComObject(CLASS_PostData) as IPostData;
end;

class function CoPostData.CreateRemote(const MachineName: string): IPostData;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_PostData) as IPostData;
end;

class function CoPostVariables.Create: IPostVariables;
begin
  Result := CreateComObject(CLASS_PostVariables) as IPostVariables;
end;

class function CoPostVariables.CreateRemote(const MachineName: string): IPostVariables;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_PostVariables) as IPostVariables;
end;

class function CoPostConfigure.Create: IPostConfigure;
begin
  Result := CreateComObject(CLASS_PostConfigure) as IPostConfigure;
end;

class function CoPostConfigure.CreateRemote(const MachineName: string): IPostConfigure;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_PostConfigure) as IPostConfigure;
end;

class function CoPostFormat.Create: IPostFormat;
begin
  Result := CreateComObject(CLASS_PostFormat) as IPostFormat;
end;

class function CoPostFormat.CreateRemote(const MachineName: string): IPostFormat;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_PostFormat) as IPostFormat;
end;

class function CoPostUserVariable.Create: IPostUserVariable;
begin
  Result := CreateComObject(CLASS_PostUserVariable) as IPostUserVariable;
end;

class function CoPostUserVariable.CreateRemote(const MachineName: string): IPostUserVariable;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_PostUserVariable) as IPostUserVariable;
end;

class function CoPostArrayVariables.Create: IPostArrayVariables;
begin
  Result := CreateComObject(CLASS_PostArrayVariables) as IPostArrayVariables;
end;

class function CoPostArrayVariables.CreateRemote(const MachineName: string): IPostArrayVariables;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_PostArrayVariables) as IPostArrayVariables;
end;

class function CoPostSimulation.Create: IPostSimulation;
begin
  Result := CreateComObject(CLASS_PostSimulation) as IPostSimulation;
end;

class function CoPostSimulation.CreateRemote(const MachineName: string): IPostSimulation;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_PostSimulation) as IPostSimulation;
end;

class function CoLaserManualToolPath.Create: ILaserManualToolPath;
begin
  Result := CreateComObject(CLASS_LaserManualToolPath) as ILaserManualToolPath;
end;

class function CoLaserManualToolPath.CreateRemote(const MachineName: string): ILaserManualToolPath;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_LaserManualToolPath) as ILaserManualToolPath;
end;

class function CoClamp.Create: IClamp;
begin
  Result := CreateComObject(CLASS_Clamp) as IClamp;
end;

class function CoClamp.CreateRemote(const MachineName: string): IClamp;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Clamp) as IClamp;
end;

class function CoClamps.Create: IClamps;
begin
  Result := CreateComObject(CLASS_Clamps) as IClamps;
end;

class function CoClamps.CreateRemote(const MachineName: string): IClamps;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Clamps) as IClamps;
end;

class function CoSolidPart.Create: ISolidPart;
begin
  Result := CreateComObject(CLASS_SolidPart) as ISolidPart;
end;

class function CoSolidPart.CreateRemote(const MachineName: string): ISolidPart;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_SolidPart) as ISolidPart;
end;

class function CoSolidParts.Create: ISolidParts;
begin
  Result := CreateComObject(CLASS_SolidParts) as ISolidParts;
end;

class function CoSolidParts.CreateRemote(const MachineName: string): ISolidParts;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_SolidParts) as ISolidParts;
end;

class function CoWorkpiece.Create: IWorkpiece;
begin
  Result := CreateComObject(CLASS_Workpiece) as IWorkpiece;
end;

class function CoWorkpiece.CreateRemote(const MachineName: string): IWorkpiece;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Workpiece) as IWorkpiece;
end;

class function CoWorkpieces.Create: IWorkpieces;
begin
  Result := CreateComObject(CLASS_Workpieces) as IWorkpieces;
end;

class function CoWorkpieces.CreateRemote(const MachineName: string): IWorkpieces;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Workpieces) as IWorkpieces;
end;

class function CoVersionInformation.Create: IVersionInformation;
begin
  Result := CreateComObject(CLASS_VersionInformation) as IVersionInformation;
end;

class function CoVersionInformation.CreateRemote(const MachineName: string): IVersionInformation;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_VersionInformation) as IVersionInformation;
end;

class function CoLicense.Create: ILicense;
begin
  Result := CreateComObject(CLASS_License) as ILicense;
end;

class function CoLicense.CreateRemote(const MachineName: string): ILicense;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_License) as ILicense;
end;

class function CoMachineConfiguration.Create: IMachineConfiguration;
begin
  Result := CreateComObject(CLASS_MachineConfiguration) as IMachineConfiguration;
end;

class function CoMachineConfiguration.CreateRemote(const MachineName: string): IMachineConfiguration;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_MachineConfiguration) as IMachineConfiguration;
end;

class function CoMachineComponent.Create: IMachineComponent;
begin
  Result := CreateComObject(CLASS_MachineComponent) as IMachineComponent;
end;

class function CoMachineComponent.CreateRemote(const MachineName: string): IMachineComponent;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_MachineComponent) as IMachineComponent;
end;

class function CoMachineComponents.Create: IMachineComponents;
begin
  Result := CreateComObject(CLASS_MachineComponents) as IMachineComponents;
end;

class function CoMachineComponents.CreateRemote(const MachineName: string): IMachineComponents;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_MachineComponents) as IMachineComponents;
end;

class function CoSnapData.Create: ISnapData;
begin
  Result := CreateComObject(CLASS_SnapData) as ISnapData;
end;

class function CoSnapData.CreateRemote(const MachineName: string): ISnapData;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_SnapData) as ISnapData;
end;

class function CoV75AcamRouter.Create: IV75Acam;
begin
  Result := CreateComObject(CLASS_V75AcamRouter) as IV75Acam;
end;

class function CoV75AcamRouter.CreateRemote(const MachineName: string): IV75Acam;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_V75AcamRouter) as IV75Acam;
end;

class function CoV75AcamMill.Create: IV75Acam;
begin
  Result := CreateComObject(CLASS_V75AcamMill) as IV75Acam;
end;

class function CoV75AcamMill.CreateRemote(const MachineName: string): IV75Acam;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_V75AcamMill) as IV75Acam;
end;

class function CoV75AcamTurning.Create: IV75Acam;
begin
  Result := CreateComObject(CLASS_V75AcamTurning) as IV75Acam;
end;

class function CoV75AcamTurning.CreateRemote(const MachineName: string): IV75Acam;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_V75AcamTurning) as IV75Acam;
end;

class function CoV75AcamMarble.Create: IV75Acam;
begin
  Result := CreateComObject(CLASS_V75AcamMarble) as IV75Acam;
end;

class function CoV75AcamMarble.CreateRemote(const MachineName: string): IV75Acam;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_V75AcamMarble) as IV75Acam;
end;

class function CoV75AcamLaser.Create: IV75Acam;
begin
  Result := CreateComObject(CLASS_V75AcamLaser) as IV75Acam;
end;

class function CoV75AcamLaser.CreateRemote(const MachineName: string): IV75Acam;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_V75AcamLaser) as IV75Acam;
end;

class function CoV75AcamWire.Create: IV75Acam;
begin
  Result := CreateComObject(CLASS_V75AcamWire) as IV75Acam;
end;

class function CoV75AcamWire.CreateRemote(const MachineName: string): IV75Acam;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_V75AcamWire) as IV75Acam;
end;

class function CoV75AcamProutaps.Create: IV75Acam;
begin
  Result := CreateComObject(CLASS_V75AcamProutaps) as IV75Acam;
end;

class function CoV75AcamProutaps.CreateRemote(const MachineName: string): IV75Acam;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_V75AcamProutaps) as IV75Acam;
end;

class function CoV75AcamCADExpress.Create: IV75Acam;
begin
  Result := CreateComObject(CLASS_V75AcamCADExpress) as IV75Acam;
end;

class function CoV75AcamCADExpress.CreateRemote(const MachineName: string): IV75Acam;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_V75AcamCADExpress) as IV75Acam;
end;

class function CoGeoBitmap.Create: IGeoBitmap;
begin
  Result := CreateComObject(CLASS_GeoBitmap) as IGeoBitmap;
end;

class function CoGeoBitmap.CreateRemote(const MachineName: string): IGeoBitmap;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_GeoBitmap) as IGeoBitmap;
end;

class function CoLatheMachineConfiguration.Create: ILatheMachineConfiguration;
begin
  Result := CreateComObject(CLASS_LatheMachineConfiguration) as ILatheMachineConfiguration;
end;

class function CoLatheMachineConfiguration.CreateRemote(const MachineName: string): ILatheMachineConfiguration;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_LatheMachineConfiguration) as ILatheMachineConfiguration;
end;

class function CoMillDataMachiningEngine.Create: IMillDataMachiningEngine;
begin
  Result := CreateComObject(CLASS_MillDataMachiningEngine) as IMillDataMachiningEngine;
end;

class function CoMillDataMachiningEngine.CreateRemote(const MachineName: string): IMillDataMachiningEngine;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_MillDataMachiningEngine) as IMillDataMachiningEngine;
end;

class function CoR2V.Create: IR2V;
begin
  Result := CreateComObject(CLASS_R2V) as IR2V;
end;

class function CoR2V.CreateRemote(const MachineName: string): IR2V;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_R2V) as IR2V;
end;

class function CoTurnGrooveData.Create: ITurnGrooveData;
begin
  Result := CreateComObject(CLASS_TurnGrooveData) as ITurnGrooveData;
end;

class function CoTurnGrooveData.CreateRemote(const MachineName: string): ITurnGrooveData;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_TurnGrooveData) as ITurnGrooveData;
end;

class function CoTurnGrooveFinishData.Create: ITurnGrooveFinishData;
begin
  Result := CreateComObject(CLASS_TurnGrooveFinishData) as ITurnGrooveFinishData;
end;

class function CoTurnGrooveFinishData.CreateRemote(const MachineName: string): ITurnGrooveFinishData;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_TurnGrooveFinishData) as ITurnGrooveFinishData;
end;

class function CoUncopyableAttribute.Create: IUncopyableAttribute;
begin
  Result := CreateComObject(CLASS_UncopyableAttribute) as IUncopyableAttribute;
end;

class function CoUncopyableAttribute.CreateRemote(const MachineName: string): IUncopyableAttribute;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_UncopyableAttribute) as IUncopyableAttribute;
end;

class function CoAlphacamObjects.Create: IAlphacamObjects;
begin
  Result := CreateComObject(CLASS_AlphacamObjects) as IAlphacamObjects;
end;

class function CoAlphacamObjects.CreateRemote(const MachineName: string): IAlphacamObjects;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_AlphacamObjects) as IAlphacamObjects;
end;

class function CoLeadData3D.Create: ILeadData3D;
begin
  Result := CreateComObject(CLASS_LeadData3D) as ILeadData3D;
end;

class function CoLeadData3D.CreateRemote(const MachineName: string): ILeadData3D;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_LeadData3D) as ILeadData3D;
end;

class function CoCommandItem.Create: ICommandItem;
begin
  Result := CreateComObject(CLASS_CommandItem) as ICommandItem;
end;

class function CoCommandItem.CreateRemote(const MachineName: string): ICommandItem;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_CommandItem) as ICommandItem;
end;

class function CoDrawings.Create: IDrawings;
begin
  Result := CreateComObject(CLASS_Drawings) as IDrawings;
end;

class function CoDrawings.CreateRemote(const MachineName: string): IDrawings;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Drawings) as IDrawings;
end;

class function CoAPTTool.Create: IAPTTool;
begin
  Result := CreateComObject(CLASS_APTTool) as IAPTTool;
end;

class function CoAPTTool.CreateRemote(const MachineName: string): IAPTTool;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_APTTool) as IAPTTool;
end;

class function CoShadedBall.Create: IShadedBall;
begin
  Result := CreateComObject(CLASS_ShadedBall) as IShadedBall;
end;

class function CoShadedBall.CreateRemote(const MachineName: string): IShadedBall;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_ShadedBall) as IShadedBall;
end;

class function CoWheelCutData.Create: IWheelCutData;
begin
  Result := CreateComObject(CLASS_WheelCutData) as IWheelCutData;
end;

class function CoWheelCutData.CreateRemote(const MachineName: string): IWheelCutData;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_WheelCutData) as IWheelCutData;
end;

class function CoCut2GeosData.Create: ICut2GeosData;
begin
  Result := CreateComObject(CLASS_Cut2GeosData) as ICut2GeosData;
end;

class function CoCut2GeosData.CreateRemote(const MachineName: string): ICut2GeosData;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_Cut2GeosData) as ICut2GeosData;
end;

class function CoToolInTurret.Create: IToolInTurret;
begin
  Result := CreateComObject(CLASS_ToolInTurret) as IToolInTurret;
end;

class function CoToolInTurret.CreateRemote(const MachineName: string): IToolInTurret;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_ToolInTurret) as IToolInTurret;
end;

class function CoToolInTurrets.Create: IToolInTurrets;
begin
  Result := CreateComObject(CLASS_ToolInTurrets) as IToolInTurrets;
end;

class function CoToolInTurrets.CreateRemote(const MachineName: string): IToolInTurrets;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_ToolInTurrets) as IToolInTurrets;
end;

class function CoToolTurret.Create: IToolTurret;
begin
  Result := CreateComObject(CLASS_ToolTurret) as IToolTurret;
end;

class function CoToolTurret.CreateRemote(const MachineName: string): IToolTurret;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_ToolTurret) as IToolTurret;
end;

class function CoToolTurrets.Create: IToolTurrets;
begin
  Result := CreateComObject(CLASS_ToolTurrets) as IToolTurrets;
end;

class function CoToolTurrets.CreateRemote(const MachineName: string): IToolTurrets;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_ToolTurrets) as IToolTurrets;
end;

class function CoWheelCutSurfaceData.Create: IWheelCutSurfaceData;
begin
  Result := CreateComObject(CLASS_WheelCutSurfaceData) as IWheelCutSurfaceData;
end;

class function CoWheelCutSurfaceData.CreateRemote(const MachineName: string): IWheelCutSurfaceData;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_WheelCutSurfaceData) as IWheelCutSurfaceData;
end;

class function CoMultiDrillUnit.Create: IMultiDrillUnit;
begin
  Result := CreateComObject(CLASS_MultiDrillUnit) as IMultiDrillUnit;
end;

class function CoMultiDrillUnit.CreateRemote(const MachineName: string): IMultiDrillUnit;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_MultiDrillUnit) as IMultiDrillUnit;
end;

class function CoMDUToolStation.Create: IMDUToolStation;
begin
  Result := CreateComObject(CLASS_MDUToolStation) as IMDUToolStation;
end;

class function CoMDUToolStation.CreateRemote(const MachineName: string): IMDUToolStation;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_MDUToolStation) as IMDUToolStation;
end;

class function CoMDUToolStations.Create: IMDUToolStations;
begin
  Result := CreateComObject(CLASS_MDUToolStations) as IMDUToolStations;
end;

class function CoMDUToolStations.CreateRemote(const MachineName: string): IMDUToolStations;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_MDUToolStations) as IMDUToolStations;
end;

class function CoMDUToolLocationPoint.Create: IMDUToolLocationPoint;
begin
  Result := CreateComObject(CLASS_MDUToolLocationPoint) as IMDUToolLocationPoint;
end;

class function CoMDUToolLocationPoint.CreateRemote(const MachineName: string): IMDUToolLocationPoint;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_MDUToolLocationPoint) as IMDUToolLocationPoint;
end;

class function CoMDUToolLocationPoints.Create: IMDUToolLocationPoints;
begin
  Result := CreateComObject(CLASS_MDUToolLocationPoints) as IMDUToolLocationPoints;
end;

class function CoMDUToolLocationPoints.CreateRemote(const MachineName: string): IMDUToolLocationPoints;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_MDUToolLocationPoints) as IMDUToolLocationPoints;
end;

class function CoTagData.Create: ITagData;
begin
  Result := CreateComObject(CLASS_TagData) as ITagData;
end;

class function CoTagData.CreateRemote(const MachineName: string): ITagData;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_TagData) as ITagData;
end;

class function CoParametricSketch.Create: IParametricSketch;
begin
  Result := CreateComObject(CLASS_ParametricSketch) as IParametricSketch;
end;

class function CoParametricSketch.CreateRemote(const MachineName: string): IParametricSketch;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_ParametricSketch) as IParametricSketch;
end;

class function CoAddInInterface.Create: IAddInInterface;
begin
  Result := CreateComObject(CLASS_AddInInterface) as IAddInInterface;
end;

class function CoAddInInterface.CreateRemote(const MachineName: string): IAddInInterface;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_AddInInterface) as IAddInInterface;
end;

class function CoAddInNotifications.Create: IAddInNotifications;
begin
  Result := CreateComObject(CLASS_AddInNotifications) as IAddInNotifications;
end;

class function CoAddInNotifications.CreateRemote(const MachineName: string): IAddInNotifications;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_AddInNotifications) as IAddInNotifications;
end;

class function CoEventData.Create: IEventData;
begin
  Result := CreateComObject(CLASS_EventData) as IEventData;
end;

class function CoEventData.CreateRemote(const MachineName: string): IEventData;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_EventData) as IEventData;
end;

class function CoEventDataFileName.Create: IEventDataFileName;
begin
  Result := CreateComObject(CLASS_EventDataFileName) as IEventDataFileName;
end;

class function CoEventDataFileName.CreateRemote(const MachineName: string): IEventDataFileName;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_EventDataFileName) as IEventDataFileName;
end;

class function CoEventDataUIVersion.Create: IEventDataUIVersion;
begin
  Result := CreateComObject(CLASS_EventDataUIVersion) as IEventDataUIVersion;
end;

class function CoEventDataUIVersion.CreateRemote(const MachineName: string): IEventDataUIVersion;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_EventDataUIVersion) as IEventDataUIVersion;
end;

class function CoEventDataText.Create: IEventDataText;
begin
  Result := CreateComObject(CLASS_EventDataText) as IEventDataText;
end;

class function CoEventDataText.CreateRemote(const MachineName: string): IEventDataText;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_EventDataText) as IEventDataText;
end;

class function CoPathsBuilder.Create: IPathsBuilder;
begin
  Result := CreateComObject(CLASS_PathsBuilder) as IPathsBuilder;
end;

class function CoPathsBuilder.CreateRemote(const MachineName: string): IPathsBuilder;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_PathsBuilder) as IPathsBuilder;
end;

class function CoApplicationOptions.Create: IApplicationOptions;
begin
  Result := CreateComObject(CLASS_ApplicationOptions) as IApplicationOptions;
end;

class function CoApplicationOptions.CreateRemote(const MachineName: string): IApplicationOptions;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_ApplicationOptions) as IApplicationOptions;
end;

class function CoAddInPostInterface.Create: IAddInPostInterface;
begin
  Result := CreateComObject(CLASS_AddInPostInterface) as IAddInPostInterface;
end;

class function CoAddInPostInterface.CreateRemote(const MachineName: string): IAddInPostInterface;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_AddInPostInterface) as IAddInPostInterface;
end;

class function CoApp.Create: IAlphaCamApp;
begin
  Result := CreateComObject(CLASS_App) as IAlphaCamApp;
end;

class function CoApp.CreateRemote(const MachineName: string): IAlphaCamApp;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_App) as IAlphaCamApp;
end;

end.
