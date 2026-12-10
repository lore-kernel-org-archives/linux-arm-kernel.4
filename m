Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5B7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GwOrQuiP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGFdeWRQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v6tLX0Zs59pKU5ctAea9K45VA2HHbSslOXySRFgWECg=; b=GwOrQuiPYX68WE
	5f49M/HWD19XtFkMELYo9J8DyvFJDFafTY/rdUk4RGeXKzhA/fRRZCLpivfH6YRTMXsHzfp5gEEMZ
	HSTg9lbI+/qdqWiqveMcvbjgXQ6s/AluB4TiPPDdTED25tY8BUf71i8TPCDd1aFQoET05rpQ9IFQC
	HD1C1Eu8xxnKIuXc4Y2x/me+QIQFRAEOtWE5RU9H2azDe7UGeUksK23UWYLOjQ/DKzZkCGzp/coku
	3osjWekrNMLSkdxt+KwuRJdiPPoGiMu8M6qf2c2zoqltKRBaGGERuT151MuxJ9XJ286J2eyOuHXwh
	B0zj1bgm3pbOSNa1r4/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc4Y-0000000EhKP-0ur9;
	Thu, 10 Dec 2026 11:12:26 +0000
Received: from mail-qt1-x833.google.com ([2607:f8b0:4864:20::833])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc4V-0000000EhJp-2BDq
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:12:24 +0000
Received: by mail-qt1-x833.google.com with SMTP id d75a77b69052e-55e7363a733so2528471cf.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:12:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796901142; cv=none;
        d=google.com; s=arc-20260327;
        b=MqPIs0JZjD7DVvxIGREUk5fBpecu/8I4cwFs3JVtgk4AWUvoTdhXNZjfwHKhLbR6mQ
         yRBK6C/mJ3o+Gs8OlFd0mUXZWjOwuxmRfuKf0+NXobbf6dQNhhOVpHoKTZniLYZUjzIw
         HXRHM22mY/Syiuti3RNnO4ibiJymVm/iO8FJlXn/pSsnuo0D9yO7evcHnonn/jlMbUDi
         4ZPRi4jRYlmSPE4BJvraUsULdfYA79hO2qdOgYHLP6TttHu4L/kgMlBj9QPn4Q8pjQGY
         1rDqvUZC3BkS0Gjofz+IJqQdcawIs6hZSaCv37xIwE+c1fYOIK36nZR15Qm2JfIoLvIs
         es3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v6tLX0Zs59pKU5ctAea9K45VA2HHbSslOXySRFgWECg=;
        fh=vnECmYdoa+A9rAQE3mFpbENQS5SvXu92ZLqP6OG9ax0=;
        b=pqUT4D9JXkCmWbdzM6KdQqQIf7tQSUXkxeehwozwl9tarTY1tLgsGTwSzUCPhdTKNZ
         i63zV7w3+3v4DGpuvQks664FvOPb1YStFUtoW7ES9IF8RNHN19H8U3n4QE9RzUHXDYum
         BbVS1cylasUcWW6/RPj8/TE7Yw91Kpr/Sk4bYdQxTo95+ERUDttkD2N45oYEcPUHo25s
         0LIiZead/79Rdr0pr3lyI1hdGniptDbqCKGH19eLCA357AdrJi1faQ3icNCKIiXXsTFK
         VingJBYTSW21C20vLFBx3fC5Fhe+LY837PDTq++AwG5vAQP/UTbVp0+B6W9xE2GS+nYK
         QiCg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901142; x=1797505942; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v6tLX0Zs59pKU5ctAea9K45VA2HHbSslOXySRFgWECg=;
        b=aGFdeWRQHwFQ94WCyBty+w5Qr6vperf/Y/ZLM+Nu7zjlCE7aKO6etIrDgBpX/IJMYs
         sDsRK9EBD2jPkqtXlS3cx9ouzuM519MTvjxn4rsOtNofLGZ6yFMX+WKphdMrUr5xBmbb
         tQkkNt10xAIQHMboG8P3IhRLb2kLaW0DtNIiAegq+MbaYFCKeXGEgypygwbgO2cPw0Bg
         scT4yNAfc2ahbxKvumldxK/0vRRRxiXYsCzL/qSCcTPcFJ/2zpKIVD36fkXRWNU5fNPz
         dHi+3sZ1EN2MRBny5qGQc12vQEMv+dUUjaStoyMsoWKqfLDv8oM8xD+lX8HFr3xs+xY5
         e7Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901142; x=1797505942;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v6tLX0Zs59pKU5ctAea9K45VA2HHbSslOXySRFgWECg=;
        b=1gYtsdjL38VlTP3tJ4++cyo07a9v3sfJ1ddBAJNg4X2kyQshG80FwCcnspyF0ljbxU
         rcsFHq2lZivMT8HFID2jnh13ZfXYIXKcilttkcRTed0XqncFs7Iv5IypDcL0A0xiukmF
         EsKV+tjW8t3lTQUjokEPF+ZdeGGync0/KQvDIFo5aAjtmNAL5l4ifXFPShj5SdgyL10+
         iNbhgpKIqwwIg7ugYddi/jEfSwSKxEwkIuxtc/lEdc0SP2PYQd7fHAPCxojS813ILeJ/
         SOwPN6nwbzYYHRMzXDNG4hrnqpwx+lbuvXoqb15GxCsWJwLVRI2yaNJTD3CAvQdQoyY7
         V40g==
X-Forwarded-Encrypted: i=1; AL+hErHNefE9tYzB23BwQYp6wXHKqg8VaVrSV84FSWW8KxDH3L8yidGrAWWVlni1bBelbVSxvo5RUUzBFdCkaSt6GRwR@lists.infradead.org
X-Gm-Message-State: APuU4Z+nSnSv/NG1rc+Yblt1KobaCaPEwblXiVk1EMidGirx6iRT8ut0
	5jctefAFskW+2BhafwoFZkqgXQg2IILOueKAn9ScgTvP4X+1vVzaQGtSHhsiH7Ykk+CQPQiHAWo
	qFYV8scIx33/NgA82FCPHPsaPEiOV0m0=
X-Gm-Gg: AZFdTZdWj+KW1QRR4B5zkmeLXv9OC6Xm46qHXag0A5rshWSAkAXyovRsyypdkkE2avc
	3inYeKUPbTxrqHo7jJGu+PJl/ijxWyy4y0UzdZA/5KEKHm9uwRPc3B4JkwQMFBbZHj1i3Ai9ip+
	CVGB7HuHfsTEh9GJYlE9Z8aqrhaLwy9MMSH8XNomLM3WL2bRODjVClNZfGtwWxBsbSvTgP+sKwA
	JEZv+KN/9lR9BD2grxtczPmWuEzPKeHZwqrL5hHOKOUz8UxGpYlJgx4vWVdmz23xOvRfXhoI6g/
	oTv4BUZVDXoiFevm1C1BS4fJDw3FU+c2HgwdOy6/fxeJUPwLIJgmdZsSxaWSc8agKYt3QqDhl2e
	arih2gs5SIgmYfq3a5qguJOSHbIMnRwcAebXHnh5F2LJYiRoEkKU0uuXsvEc=
X-Received: by 2002:ac8:4044:0:b0:55b:aadd:32bd with SMTP id
 d75a77b69052e-55e7d98e219mr86469271cf.2.1796901142043; Thu, 10 Dec 2026
 03:12:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
 <20261208-scmi-cfg-v1-1-d5c3308f348d@gmail.com> <axkeGUesWDN0TMXc@pluto>
In-Reply-To: <axkeGUesWDN0TMXc@pluto>
From: James B <jbuck2005@gmail.com>
Date: Thu, 10 Dec 2026 06:12:10 -0500
X-Gm-Features: Aa3M54q1jpxP2dECbxznkNA3uplTSoGwQOb7ty2NcN6yEZSXqRIhfLmntKHlMwU
Message-ID: <CAP_1ESepMWvu=JzXmC-tG49X7e_nmyrT_wBm8SDv0tYT2ZGB7A@mail.gmail.com>
Subject: Re: [PATCH RESEND 1/2] firmware: arm_scmi: sensors: Report a missing SENSOR_CONFIG_SET
To: Cristian Marussi <cristian.marussi@arm.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, 
	James Buck <jbuck2005+linux@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_031223_578595_62B6A341 
X-CRM114-Status: GOOD (  39.49  )
X-Spam-Score: -0.8 (/)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(resent as plain-test for archive)

Hi Cristian,

On Wed, Dec 09, 2026 at 04:23 AM, Cristian Marussi wrote:
> ...BUT if the protocol version is newer, since ths command is MANDATORY,
> 'leaving out' this command is not an option for the FW, i.e. the FW is
> out of spec if Version > 0x20000 and SENSOR_COFNIG_SET is missing,
> and this should be flagged and not simply workarounded silently, because
> in this way you potentially hide a FW problem.

Agreed, thanks for explaining.

> IOW while this fix certainly works, I think is the wrong one: you should
> return -EOPNOTSUPP based on the detected FW version, NOT by checking
> PROTOCOL_MESSAGE_ATTRIBUTES.
>
> If by any chance then someone reports that their FW is indeed failing
> anyway because is out-of-spec, an ad-hoc quirk could be needed, but this
> is not your case as of now right ?

Right. The firmware on my board (CIX Sky1, Orange Pi 6) reports version
1.0 of the sensor protocol, so a version check covers it. I have no
firmware that claims 2.0 or later without the command.

> ... this is the wrong Fixes tag since it refers to the SCMI HWON driver, =
not to
> the SCMI Sensor protocol that you are patching here.

v2 uses 7b83c5f41088 ("firmware: arm_scmi: Add SCMI v3.0 sensor
configuration support").

> Not sure that this is needed, the error is self-explaining and all of
> these ops usually can fail.

Dropped in v2.

I will send v2 of this patch on its own, since Guenter has already
applied 2/2.

Thanks,
James

On Wed, Dec 9, 2026 at 4:23=E2=80=AFAM Cristian Marussi
<cristian.marussi@arm.com> wrote:
>
> On Tue, Dec 08, 2026 at 03:26:52PM -0500, James Buck via B4 Relay wrote:
> > From: James Buck <jbuck2005+linux@gmail.com>
> >
> > SENSOR_CONFIG_SET was added in version 2.0 of the SCMI sensor
>
> Hi,
>
> > protocol. Platforms that implement an older version of the protocol,
> > or leave the command out, still get the request from
> > scmi_sensor_config_set() and fail it with whatever error their
> > firmware picks. Callers cannot tell that apart from a real failure to
> > configure a sensor.
>
> Indeed nobody checked if the command was supported on all version when
> this behavior was introduced, thanks, good catch...
>
> ...BUT if the protocol version is newer, since ths command is MANDATORY,
> 'leaving out' this command is not an option for the FW, i.e. the FW is
> out of spec if Version > 0x20000 and SENSOR_COFNIG_SET is missing,
> and this should be flagged and not simply workarounded silently, because
> in this way you potentially hide a FW problem.
>
> >
> > That matters since scmi-hwmon started to enable every sensor with
> > SENSOR_CONFIG_SET at probe and to drop the ones where that fails: on
> > such a platform it now drops all of them.
> >
> > Ask the platform once, with PROTOCOL_MESSAGE_ATTRIBUTES, whether it
> > implements SENSOR_CONFIG_SET, and return -EOPNOTSUPP from
> > scmi_sensor_config_set() without sending anything when it does not.
>
> IOW while this fix certainly works, I think is the wrong one: you should
> return -EOPNOTSUPP based on the detected FW version, NOT by checking
> PROTOCOL_MESSAGE_ATTRIBUTES.
>
> If by any chance then someone reports that their FW is indeed failing
> anyway because is out-of-spec, an ad-hoc quirk could be needed, but this
> is not your case as of now right ?
>
> >
> > Fixes: 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they can b=
e read")
>
> ... this is the wrong Fixes tag since it refers to the SCMI HWON driver, =
not to
> the SCMI Sensor protocol that you are patching here.
>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: James Buck <jbuck2005+linux@gmail.com>
> > ---
> >  drivers/firmware/arm_scmi/sensors.c | 12 ++++++++++++
> >  include/linux/scmi_protocol.h       |  3 ++-
> >  2 files changed, 14 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/firmware/arm_scmi/sensors.c b/drivers/firmware/arm=
_scmi/sensors.c
> > index 8cc78393c..6ff377e35 100644
> > --- a/drivers/firmware/arm_scmi/sensors.c
> > +++ b/drivers/firmware/arm_scmi/sensors.c
> > @@ -216,6 +216,7 @@ struct scmi_sensor_update_notify_payld {
> >  struct sensors_info {
> >       bool notify_trip_point_cmd;
> >       bool notify_continuos_update_cmd;
> > +     bool config_set_cmd;
> >       int num_sensors;
> >       int max_requests;
> >       u64 reg_addr;
> > @@ -809,6 +810,9 @@ static int scmi_sensor_config_set(const struct scmi=
_protocol_handle *ph,
> >       if (sensor_id >=3D si->num_sensors)
> >               return -EINVAL;
> >
> > +     if (!si->config_set_cmd)
> > +             return -EOPNOTSUPP;
> > +
>
> Use ph->version as said above to return
>
> >       ret =3D ph->xops->xfer_get_init(ph, SENSOR_CONFIG_SET,
> >                                     sizeof(*msg), 0, &t);
> >       if (ret)
> > @@ -1164,6 +1168,14 @@ static int scmi_sensors_protocol_init(const stru=
ct scmi_protocol_handle *ph)
> >       ret =3D scmi_sensor_attributes_get(ph, sinfo);
> >       if (ret)
> >               return ret;
> > +
> > +     /*
> > +      * SENSOR_CONFIG_SET only exists from version 2.0 of the protocol=
,
> > +      * so ask the platform whether it implements it.
> > +      */
> > +     sinfo->config_set_cmd =3D
> > +             !ph->hops->protocol_msg_check(ph, SENSOR_CONFIG_SET, NULL=
);
> > +
>
> ...so this is not needed.
>
> >       sinfo->sensors =3D devm_kzalloc_objs(ph->dev, *sinfo->sensors,
> >                                          sinfo->num_sensors);
> >       if (!sinfo->sensors)
> > diff --git a/include/linux/scmi_protocol.h b/include/linux/scmi_protoco=
l.h
> > index 3f7cc35eb..c64803863 100644
> > --- a/include/linux/scmi_protocol.h
> > +++ b/include/linux/scmi_protocol.h
> > @@ -510,7 +510,8 @@ enum scmi_sensor_class {
> >   *                        supports it and if the @reading array size o=
f
> >   *                        @count entry equals the sensor num_axis
> >   * @config_get: Get sensor current configuration
> > - * @config_set: Set sensor current configuration
> > + * @config_set: Set sensor current configuration; returns -EOPNOTSUPP =
if the
> > + *           platform does not implement SENSOR_CONFIG_SET
>
> Not sure that this is needed, the error is self-explaining and all of
> these ops usually can fail.
>
> Thanks,
> Cristian
>

