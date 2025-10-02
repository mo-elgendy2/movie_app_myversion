import 'package:movie_app/core/responsive/device_screen_info.dart';

extension Resposive on num {
  get h {
    return DeviceScreenInfo.screenHeight() * this;
  }

  get w {
    return DeviceScreenInfo.screenWidth() * this;
  }

  get sp {
    return DeviceScreenInfo.textCal() * this;
  }
}
