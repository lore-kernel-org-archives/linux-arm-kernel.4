Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3781606A339
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 10:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aK4kiMIl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9AqyTkl03UdPxkORnd7aQQR5GSM8Ida/GyRc8z1G7NI=; b=aK4kiMIlZE9MXyM0SluSpctk9R
	hxcngkhQXR8HScJHLK1svLIY55RuFmvQIIWxYNo9vh1FanhDYWxzZe9XT5cSj7muZSufzmpDfZyio
	PvAXE/sVHjyGRKCGmgguMERkSY/cOrhoo6RGcyIK5Wn/IO6W472VoiQv1TjG7BK1EqHQzE3B6uJXH
	roNWcLn3aI2bzEFYPksKzymhIX72G+pvrTIGH5JYthTNljMtk+07BOVpAP2n8RFkHos4iIeAcJRQ7
	CaxY07Pz7Wl4dpds67lpyBmkypg9QxeZW8uDQh4Ij1+pCZg4cQwuNl1ynjhda/Fiqp1jmS1hvQbRu
	+QZ3B7ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfx8V-0000000APC6-43bU;
	Tue, 22 Dec 2026 10:30:30 +0000
Received: from mail-yw1-f180.google.com ([209.85.128.180])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfx8S-0000000AP9u-0coK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 10:30:25 +0000
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b8f7e93005so5838177b3.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 02:30:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935423; x=1798540223;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9AqyTkl03UdPxkORnd7aQQR5GSM8Ida/GyRc8z1G7NI=;
        b=tD8DFI074L8tZ+tuOI7p7gXajURHUHLb76d6wsNcxyHB1qp1pThf+0HyzRidkJGRxE
         14WA+ojXlnRbqluxIcmWl2HOokD7ixLI4EKpYDTQbyCA9gORcZ8bM54bDlah3KBJmKU9
         4EdjHwYJh4NiCBNhszsSPw4Wd1jNszD+3op1AzEfbaLfUc7hIm6/vDpK8dgoaNMTSVfn
         D40gYBlilRInAfPLIeGGIxULrByKrO9vy7DXyyKalAxZ5Z22ZNO68Hn0xyDvFoswgek9
         KKQlDOIWElBpS9C/3vMdu9qCOWU4+dr7+1Nd5TjQ4TH8UOlRVX8JPuQ/8FrUA89Y/KqA
         0I2w==
X-Forwarded-Encrypted: i=1; AL+hErGfPMngx/nGADum0sDXsxkNoS/TUjKq4KBWbPm3sOV+aj8otPFtWE/uOFeH3FcTOjhNyDYK+3f0VkeNstOje8Yd@lists.infradead.org
X-Gm-Message-State: AB4q+uHOvpAJf6qz9XfsGDjZm52+FxnZFqMJd+1wdedPIByXkBDlznkP
	OU32y4IYDW9PzeH2rPDjelxx38vVJ8/MtSBhHV3Vs3p7ts5xpw+FkUiJ5pwpVlfWnpY=
X-Gm-Gg: AZFdTZeAkBb3T2weE3RrQV0qkaFcrBqi5k5EyCR9x0lauXQgDHAKEitfM/M1m8r/pOK
	rnHs2KMpFEs5ym0Qw03OBa0Ys8y76nfVVpmtwDEk54mWi/VfGwuvlYtSieREcKg87ZaZApq9Iuk
	fJVk/mA7SM6Z+3VWg6EhZwdsUPET8WBZl+Qo/mQlgtwCpfXwf6fYjHjFWDvWt4JxorBtnlO5EZR
	MFcYXncEhjTSon2r8E7Gk6FY8kJT1IK7VwmKo3bwipm8OL1cATinhxX7yz7n0CdPWDlZAK4UW1A
	xEaLe4MZPABXoNudN7JhLcuY4ZGf0ucPOB9HnqGJ8Tzfloq63Ebu38ZrdsE6I9rqFhQuT8+2D+S
	rhUaUAwVNjAv5Qdr1xF9bVnf3dkNND3gLfj4nKrUnFkuvTztO779VJ3TLb7xfXwi9ytdKrct/hp
	h56D813vBPmvw3r3F5e6M6M7l1ahnNnGIf4MKqOGS3w72TeP6KY0568YaDubLav7a0sYfRbMen2
	4eV2iOdPnAOHXYP/aZ9NKDLbXxGHMvRn5yxNufcpb3baSO+uGQt7ZGilKQbgwbZOeaYcY6Ue+ox
	J5fwECpzpfvkSzuXpPwwg2G+hsbRNCs7Lo2BMBovKFsLyzZwxJCiWnC/aQmwy4O85f/6DCDYGyh
	jCGoSXcCbtQkqAuJgZvQ3cwBwxEgOIEzAhMKOMjT+OlfbdNfZy64ukXqPYGaPJKF5cgJIvOjLht
	yO59Uv2LR9jYZIx8i76QPi
X-Received: by 2002:a05:690c:30c:b0:8b8:eff3:b3f0 with SMTP id 00721157ae682-8b919313d66mr4940687b3.33.1797935422646;
        Tue, 22 Dec 2026 02:30:22 -0800 (PST)
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com. [74.125.224.53])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b903e13000sm23567227b3.43.2026.12.22.02.30.21
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 02:30:21 -0800 (PST)
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-681e52d248bso478920d50.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 02:30:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFuZVSBbD+LxCtrQeEWMtVVtt/I7CbIpRUxJ7BmJwNLBO8Qwzn7x4wkGHAAJbzQipnKWOk6KuJbBrvHXLKZ0rTt@lists.infradead.org
X-Received: by 2002:a05:690e:a45:b0:680:1799:4875 with SMTP id
 956f58d0204a3-6820eb1dec4mr486607d50.39.1797935420905; Tue, 22 Dec 2026
 02:30:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202115324.269132-1-tanure@linux.com>
In-Reply-To: <20261202115324.269132-1-tanure@linux.com>
From: Lucas Tanure <tanure@linux.com>
Date: Tue, 22 Dec 2026 10:30:09 +0000
X-Gmail-Original-Message-ID: <CAJX_Q+34zQPHvWyYxK4BXLTNe=BS9xm+ONYqX0FqEjETfWnjQw@mail.gmail.com>
X-Gm-Features: Aa3M54pdEAVrUzvSbHmX_XFAobyZRFX4QVy77SQ7tnmgJlquvPFSHhWCkyzHngs
Message-ID: <CAJX_Q+34zQPHvWyYxK4BXLTNe=BS9xm+ONYqX0FqEjETfWnjQw@mail.gmail.com>
Subject: Re: [PATCH] clk: meson: t7: keep the always-on PWM clocks running
To: Neil Armstrong <neil.armstrong@linaro.org>, Jerome Brunet <jbrunet@baylibre.com>, 
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Chuan Liu <chuan.liu@amlogic.com>, 
	linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_023024_196083_8F5C83F2 
X-CRM114-Status: GOOD (  18.14  )
X-Spam-Score: 0.3 (/)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: tanure@linux.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 11:53=E2=80=AFAM Lucas Tanure <tanure@linux.com> wro=
te:
>
> On T7 boards the always-on PWM outputs set the supply voltages: on the
> Khadas VIM4 they drive both CPU clusters, the SoC core, the memory, the
> GPU and the NPU.
>
> When the PWM driver is a module, these clocks are still unclaimed when
> the kernel switches off unused clocks at boot. Each PWM output then
> freezes high or low and its supply jumps to its lowest or highest
> voltage. About one cold boot in three hangs or corrupts memory.
>
> Keep these clocks running at boot, as the S4 driver already does for
> its PWM clocks.
>
> Fixes: fab4d651b592 ("clk: meson: t7: add t7 clock peripherals controller=
 driver")
> Suggested-by: Chuan Liu <chuan.liu@amlogic.com>
> Link: https://lore.kernel.org/all/b16d8f3a-0f12-4e0e-950a-854d28481519@am=
logic.com/
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  drivers/clk/meson/t7-peripherals.c | 24 ++++++++++++------------
>  1 file changed, 12 insertions(+), 12 deletions(-)
>
> diff --git a/drivers/clk/meson/t7-peripherals.c b/drivers/clk/meson/t7-pe=
ripherals.c
> index 2f429ea86796..2876d9a5499c 100644
> --- a/drivers/clk/meson/t7-peripherals.c
> +++ b/drivers/clk/meson/t7-peripherals.c
> @@ -899,35 +899,35 @@ static T7_COMP_GATE(pwm_f, PWM_CLK_EF_CTRL, 24, 0);
>
>  static T7_COMP_SEL(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 9, 0x3, t7_pwm_parents)=
;
>  static T7_COMP_DIV(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 0, 8);
> -static T7_COMP_GATE(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 8, 0);
> +static T7_COMP_GATE(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 8, CLK_IGNORE_UNUSED);
>
>  static T7_COMP_SEL(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 25, 0x3, t7_pwm_parents=
);
>  static T7_COMP_DIV(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 16, 8);
> -static T7_COMP_GATE(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 24, 0);
> +static T7_COMP_GATE(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 24, CLK_IGNORE_UNUSED)=
;
>
>  static T7_COMP_SEL(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 9, 0x3, t7_pwm_parents)=
;
>  static T7_COMP_DIV(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 0, 8);
> -static T7_COMP_GATE(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 8, 0);
> +static T7_COMP_GATE(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 8, CLK_IGNORE_UNUSED);
>
>  static T7_COMP_SEL(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 25, 0x3, t7_pwm_parents=
);
>  static T7_COMP_DIV(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 16, 8);
> -static T7_COMP_GATE(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 24, 0);
> +static T7_COMP_GATE(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 24, CLK_IGNORE_UNUSED)=
;
>
>  static T7_COMP_SEL(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 9, 0x3, t7_pwm_parents)=
;
>  static T7_COMP_DIV(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 0, 8);
> -static T7_COMP_GATE(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 8, 0);
> +static T7_COMP_GATE(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 8, CLK_IGNORE_UNUSED);
>
>  static T7_COMP_SEL(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 25, 0x3, t7_pwm_parents=
);
>  static T7_COMP_DIV(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 16, 8);
> -static T7_COMP_GATE(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 24, 0);
> +static T7_COMP_GATE(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 24, CLK_IGNORE_UNUSED)=
;
>
>  static T7_COMP_SEL(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 9, 0x3, t7_pwm_parents)=
;
>  static T7_COMP_DIV(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 0, 8);
> -static T7_COMP_GATE(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 8, 0);
> +static T7_COMP_GATE(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 8, CLK_IGNORE_UNUSED);
>
>  static T7_COMP_SEL(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 25, 0x3, t7_pwm_parents=
);
>  static T7_COMP_DIV(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 16, 8);
> -static T7_COMP_GATE(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 24, 0);
> +static T7_COMP_GATE(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 24, CLK_IGNORE_UNUSED)=
;
>
>  static const struct clk_parent_data t7_sys_pclk_parents =3D { .fw_name =
=3D "sys" };
>
> @@ -1015,10 +1015,10 @@ static T7_SYS_PCLK(sys_ts_gpu,          SYS_CLK_E=
N0_REG2, 31,   0);
>  static T7_SYS_PCLK(sys_ts_nna,         SYS_CLK_EN0_REG3, 0,    0);
>  static T7_SYS_PCLK(sys_ts_vpu,         SYS_CLK_EN0_REG3, 1,    0);
>  static T7_SYS_PCLK(sys_ts_hevc,                SYS_CLK_EN0_REG3, 2,    0=
);
> -static T7_SYS_PCLK(sys_pwm_ao_ab,      SYS_CLK_EN0_REG3, 3,    0);
> -static T7_SYS_PCLK(sys_pwm_ao_cd,      SYS_CLK_EN0_REG3, 4,    0);
> -static T7_SYS_PCLK(sys_pwm_ao_ef,      SYS_CLK_EN0_REG3, 5,    0);
> -static T7_SYS_PCLK(sys_pwm_ao_gh,      SYS_CLK_EN0_REG3, 6,    0);
> +static T7_SYS_PCLK(sys_pwm_ao_ab,      SYS_CLK_EN0_REG3, 3,    CLK_IGNOR=
E_UNUSED);
> +static T7_SYS_PCLK(sys_pwm_ao_cd,      SYS_CLK_EN0_REG3, 4,    CLK_IGNOR=
E_UNUSED);
> +static T7_SYS_PCLK(sys_pwm_ao_ef,      SYS_CLK_EN0_REG3, 5,    CLK_IGNOR=
E_UNUSED);
> +static T7_SYS_PCLK(sys_pwm_ao_gh,      SYS_CLK_EN0_REG3, 6,    CLK_IGNOR=
E_UNUSED);
>  static T7_SYS_PCLK(sys_pwm_ab,         SYS_CLK_EN0_REG3, 7,    0);
>  static T7_SYS_PCLK(sys_pwm_cd,         SYS_CLK_EN0_REG3, 8,    0);
>  static T7_SYS_PCLK(sys_pwm_ef,         SYS_CLK_EN0_REG3, 9,    0);
>
> base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
> --
> 2.56.1
>
ping

