import {
  defaultLayoutConfiguration,
  FeatureDescriptor,
} from '@vyuh/sanity-schema-core';
import { FormDescriptor, FormSchemaBuilder } from './objects/form';
import { formAction } from './actions/formAction';
import {
  CardDescriptor,
  ConditionalDescriptor,
  DividerDescriptor,
  GroupDescriptor,
  PortableTextDescriptor,
  RouteDescriptor,
} from '@vyuh/sanity-schema-system';
import {
  TextFieldDescriptor,
  TextFieldSchemaBuilder,
} from './objects/textField';
import {
  defaultSelectLayout,
  selectDialogLayout,
  SelectFieldDescriptor,
  SelectFieldSchemaBuilder,
} from './objects/selectField';
import {
  DateTimeFieldDescriptor,
  DateTimeFieldSchemaBuilder,
} from './objects/dateTimeField';
import {
  NumberFieldDescriptor,
  NumberFieldSchemaBuilder,
} from './objects/numberField';
import {
  CheckboxFieldDescriptor,
  CheckboxFieldSchemaBuilder,
} from './objects/checkboxField';
import {
  SwitchFieldDescriptor,
  SwitchFieldSchemaBuilder,
} from './objects/switchField';
import {
  SliderFieldDescriptor,
  SliderFieldSchemaBuilder,
} from './objects/sliderField';
import {
  RangeSliderFieldDescriptor,
  RangeSliderFieldSchemaBuilder,
} from './objects/rangeSliderField';
import { required } from './validations/required';
import {
  creditCard,
  email,
  ipAddress,
  regex,
  stringLength,
  url,
} from './validations/string';
import {
  StepFormDescriptor,
  StepFormSchemaBuilder,
} from './objects/step-form.ts';
import {
  ImagePickerFieldDescriptor,
  ImagePickerFieldSchemaBuilder,
} from './objects/imagePickerField.ts';
import {
  FilePickerFieldDescriptor,
  FilePickerFieldSchemaBuilder,
} from './objects/filePickerField.ts';
import {
  PhoneNumberFieldDescriptor,
  PhoneNumberFieldSchemaBuilder,
} from './objects/phoneNumberField.ts';
import { BsBarChartSteps } from 'react-icons/bs';
import {
  DependencyFieldDescriptor,
  DependencyFieldSchemaBuilder,
} from './objects/dependencyField.ts';
import { RiExpandLeftRightFill } from 'react-icons/ri';

const fieldItems = [
  { type: TextFieldDescriptor.schemaType },
  { type: SelectFieldDescriptor.schemaType },
  { type: CheckboxFieldDescriptor.schemaType },
  { type: SwitchFieldDescriptor.schemaType },
  { type: DateTimeFieldDescriptor.schemaType },
  { type: NumberFieldDescriptor.schemaType },
  { type: SliderFieldDescriptor.schemaType },
  { type: RangeSliderFieldDescriptor.schemaType },
  { type: ImagePickerFieldDescriptor.schemaType },
  { type: FilePickerFieldDescriptor.schemaType },
  { type: PhoneNumberFieldDescriptor.schemaType },
  { type: DependencyFieldDescriptor.schemaType },
];

export const forms = new FeatureDescriptor({
  name: 'forms',
  title: 'Forms',
  description: 'Forms package for the Vyuh framework',
  contents: [
    new RouteDescriptor({
      regionItems: [
        { type: FormDescriptor.schemaType },
        { type: StepFormDescriptor.schemaType },
      ],
    }),
    new ConditionalDescriptor({
      items: [{ type: FormDescriptor.schemaType }, ...fieldItems],
    }),
    new GroupDescriptor({
      items: fieldItems,
    }),
    new FormDescriptor({
      items: [
        ...fieldItems,
        { type: CardDescriptor.schemaType },
        { type: GroupDescriptor.schemaType },
        { type: ConditionalDescriptor.schemaType },
        { type: PortableTextDescriptor.schemaType },
        { type: DividerDescriptor.schemaType },
      ],
      layouts: [
        defaultLayoutConfiguration(
          `${FormDescriptor.schemaType}.layout.default`,
        ),
      ],
    }),
    new StepFormDescriptor({
      layouts: [
        defaultLayoutConfiguration(
          `${StepFormDescriptor.schemaType}.layout.default`,
        ),
        defaultLayoutConfiguration(
          `${StepFormDescriptor.schemaType}.layout.stepper`,
          'Vertical Stepper',
          BsBarChartSteps,
        ),
        defaultLayoutConfiguration(
          `${StepFormDescriptor.schemaType}.layout.single`,
          'Single Step',
          RiExpandLeftRightFill,
        ),
      ],
    }),
    new TextFieldDescriptor({
      layouts: [
        defaultLayoutConfiguration(
          `${TextFieldDescriptor.schemaType}.layout.default`,
        ),
      ],
      validations: [
        required,
        email,
        url,
        ipAddress,
        creditCard,
        regex,
        stringLength,
      ],
    }),
    new SelectFieldDescriptor({
      layouts: [defaultSelectLayout, selectDialogLayout],
      validations: [required],
    }),
    new DateTimeFieldDescriptor({
      layouts: [
        defaultLayoutConfiguration(
          `${DateTimeFieldDescriptor.schemaType}.layout.default`,
        ),
      ],
      validations: [required],
    }),
    new NumberFieldDescriptor({
      validations: [required],
    }),
    new CheckboxFieldDescriptor({
      validations: [required],
    }),
    new SwitchFieldDescriptor({
      validations: [required],
    }),
    new SliderFieldDescriptor({
      validations: [required],
    }),
    new RangeSliderFieldDescriptor({
      validations: [required],
    }),
    new ImagePickerFieldDescriptor({
      validations: [required],
    }),
    new FilePickerFieldDescriptor({
      validations: [required],
    }),
    new PhoneNumberFieldDescriptor({
      validations: [required],
    }),
  ],

  contentSchemaBuilders: [
    new FormSchemaBuilder(),
    new StepFormSchemaBuilder(),
    new TextFieldSchemaBuilder(),
    new SelectFieldSchemaBuilder(),
    new CheckboxFieldSchemaBuilder(),
    new SwitchFieldSchemaBuilder(),
    new DateTimeFieldSchemaBuilder(),
    new NumberFieldSchemaBuilder(),
    new SliderFieldSchemaBuilder(),
    new RangeSliderFieldSchemaBuilder(),
    new ImagePickerFieldSchemaBuilder(),
    new FilePickerFieldSchemaBuilder(),
    new PhoneNumberFieldSchemaBuilder(),
    new DependencyFieldSchemaBuilder(),
  ],
  actions: [formAction],
});
