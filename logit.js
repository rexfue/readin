import { DateTime} from 'luxon'

export function logit(str) {
    let s = `${DateTime.now().toISO()} => ${str}`;
    console.log(s);
}

export function logerror(str) {
    let s = `${DateTime.utc().toISO()} => *** ERROR *** ${str}`;
    console.log(s);
}

