Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8527D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 07:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PQMlqwws;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hNDovlNP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4lmpKexhmUBUyr3dofm5QkpWTM5ekh/sQyHO0pZidvI=; b=PQMlqwwsdf9bbl
	gI92fmHoMRJK9LSawJGyAJRhyuHWzIaoziEQOJaA2ptuiKrZ5ishTsmeLyE9r3yVPqeV5J09Mz1vI
	B9aCKyhtZPez0sS6EmDaqXbOGXdBBQiv59TpYhh4s1uU4GcXwdW/vlso3Ab44QDb5PEJC/LFpbRCj
	zACrZ9vn9DiYuo02B7NZ9njcND/Seeq5CWfa1faK+4Vip/e9kRwn6MokHPNpl5WEM/Y5j5ItV2i3u
	Ge5S/7G4sor81fa/7sAOnuBZaOVvALxLOVRCiDOXTLb0CMMNNd919PIMkRg2cKs9irapaNWRHK4l/
	bUdO3EcZub20Dv/V9mjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbv10-0000000HXOg-1UT7;
	Fri, 11 Dec 2026 07:26:02 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbv0x-0000000HXMz-2TP7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 07:26:00 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso553711a12.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 23:25:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796973955; cv=none;
        d=google.com; s=arc-20260327;
        b=Z4Dbv1sJGESDLtUJxQrOdsLTDP9kb46mobgSOhzzIG09haFFf+cfLySnAjDEM/3MpH
         eJQnenEf8E998tcHsiII2DTRGUvl66f5WRIkQB3005xJa0UZjTrj9yeMOCsnWZFtt2xG
         Z+SFOTKnbLG9gpBL6NkEYeNzr7kwLEnVRb2Whm8ZHxAIGF88qkXTp/pPBvsL0rm11MV3
         EBUZ0oY1vvAxAKRJaMi/lztzjVoF56UdW5gTUcRlV1QidQsBjxaE9ihr0CF9HYrjs0vx
         IecWSV4y2uR6VMbpEkOHUaMRekuucMnrlAh/5/ZKzOIphG+5hcQewoeKbfmb84Bg2lBI
         Rx1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4lmpKexhmUBUyr3dofm5QkpWTM5ekh/sQyHO0pZidvI=;
        fh=7l6hj2peqN2WyFpCTGmXkAXkwNDwSH6QveCwevbUVxA=;
        b=flDxrBNOGmMtcBKOjJGRor4xF34vkvTg87asy6fOy1FKeVr3DIItHGbWxv3/sCwr14
         STsQXWEETRGrbxxfNsXq1e7UkdbhHuOI8WKbpnXzgelMo6cgt8Z0dPaiayHlXS9UwOcR
         eFMSdSZCLAwfUrb3kuhxT8IWbds6RdR73DD/nC6pZpSTH5uUnDlXEs75SQUlILH8ZD/g
         P1eP/jeI7ulQhT0fxXphoRshdTDD4DMv+iDbCI3ZuU+ODebFqU3o8WLgYPMk11Db8a6R
         ZZOPqh3VKraEsI/oE7jp+SxXV+Se3LexzSvr7eRNW2wDD0kwlLiD0/FadH+RjeN/ALYr
         HLwA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796973955; x=1797578755; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4lmpKexhmUBUyr3dofm5QkpWTM5ekh/sQyHO0pZidvI=;
        b=hNDovlNP2tmcvTunu2Z5FSHg43W6mq5/LOH+YVZt4wD7kyd4Q2yomEoihsap6KGCbt
         Zp/n60uk81uBKbnoL1Sxrt2oPv9//dnv7c2k6DPiTv3TDf6yx5/FMQLEHYkDUHx2Qrlb
         0d0x/wzzrgl6MmwJcDHr7ugPmFdN9Nx9eFt+y/5zgbuPPsiusAjOLFzxhpXSTTUs275Z
         0BVeBL/aBmKZbDSs6094kCao/rvg4ayj03f5b9vKXOqYd1I/wkfFpCcCEIaERcQ/g2KY
         POq0sFeiH8ZaRWIsw3IHbTLOJqb2mioXFEQGUiFb/nXTfxFK6sGnsUaNZO7QO2X1mvOP
         evPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973955; x=1797578755;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lmpKexhmUBUyr3dofm5QkpWTM5ekh/sQyHO0pZidvI=;
        b=n0/l7rbVsQa52sLMcSszDuGwZhhH5EKq2WgxC00u8VLHQBtI6XkMgtxQ/4BhR/JFls
         kgKHiMHLKeJXV3IsG7h39gMA9/Y9cDbKXTqUTfDjYnIaJl+WnIg8YoLaJYmn9KxhQPgh
         2MKFbFGh5SgxUJQN3/usEIMTmVDaWlcTN7cmiUKbxMHSZCPwSssoUa11Wyzwbs2cvlHK
         oO4OESbDY2WMoQzW+4h0iBdBTfhEGEKFppi8BAt2Hca2lCSr7458Vsnp61OgF7Ok4uI1
         OETsYUCSZ5EE+kMGEeoI1B42a2PGuXTr1D9D0XkjN6bcUBbqFbfBGPM09Ee+HADDampf
         BJrQ==
X-Forwarded-Encrypted: i=1; AL+hErFBHzspwGhoVoviD9oQbhZ1jpJ7ihDhwB7SeHviGWAhySsfqGYpkFPCx/3vIaBcT2XLhlCYPb8sk0SWGQS6d7FQ@lists.infradead.org
X-Gm-Message-State: AB4q+uFvFJSZoyMvWTJvqLU2sd1AwAN+yD3eviJbC9HkWASa3a/jwrAr
	N9u0BfEVE8hIACVPyXgeOzqPsOd2fl6lfTxPyhZUDsRCT25D7hIUqndfLKlJUlaw5ypXffEMG1b
	Cl6lSc58XOq2KXMxzvfwTi9CG8NY8fo1QELrHecKp2g==
X-Gm-Gg: AZFdTZfiNeZCuGshfKHSQxB409smVlsM7vnRwhreQmrdRZyxYp9Z7Ae5pvu95RkEJ5D
	LfLZlUg2BWoZRf4pcFNfqMdXoBhA4XFcvNbVkRbTrx/FrjcM5MQmHYUZp+nJREq44/YSJisg0gi
	kFwZii+HATa676TUSS4iOuOY5cou1oLiXJkMcVCXL7cLUqtWx1sYVrkM1J+h2qg8ALWMgPB4KHm
	VlCLB0aKEbY9+yu1ER4TV6SiA7y/7zQEjbfnQxjHBYdQAhqt+8tPlIfUpszoKTC5YVTj7joVxCh
	auAl1mD8259iwsfcVYV0D1LXiMkXjh0qOJuz5jVj9biZKbnFj0sqRnIUAPrqBo6TF9b/2I24uLQ
	n/SvA5KzU6ot2LEtm2MIZYQZM++n/HejHlK0Nxfk=
X-Received: by 2002:a05:6402:1941:b0:6b6:fec8:d0a8 with SMTP id
 4fb4d7f45d1cf-6c16d654af5mr1075620a12.43.1796973955053; Thu, 10 Dec 2026
 23:25:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210055041.60488-1-cuiyunhui@bytedance.com>
 <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com> <CAEEQ3w=HcSCqMh478WXYYc5YmmLPkx1QY-DJiYgi_4=1Sr8Avw@mail.gmail.com>
 <0f5989ae-1f0a-4652-bc06-55593f88b6f9@linux.dev>
In-Reply-To: <0f5989ae-1f0a-4652-bc06-55593f88b6f9@linux.dev>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Fri, 11 Dec 2026 15:25:08 +0800
X-Gm-Features: Aa3M54oNcCi3wW9RAKUVKYfwzLuEkjBbDViMI6P9b0kEKlHsyEKavZq8jyxtSnY
Message-ID: <CAEEQ3wm6+BDXFVJFQ2rP7VNHuZrouwPY5_z17_kLNBQ95mFd8Q@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] drivers/perf: riscv: Fix crash after PMU
 driver unbind/rebind
To: Atish Patra <atish.patra@linux.dev>
Cc: Yicong Yang <yang.yicong@picoheart.com>, anup@brainfault.org, will@kernel.org, 
	mark.rutland@arm.com, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, thecharlesjenkins@gmail.com, 
	linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_232559_657567_49B05EEE 
X-CRM114-Status: GOOD (  24.55  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Atish,

On Fri, Dec 11, 2026 at 3:21=E2=80=AFPM Atish Patra <atish.patra@linux.dev>=
 wrote:
>
>
> On 12/10/26 7:46 PM, yunhui cui wrote:
> > Hi Yicong,
> >
> > On Thu, Dec 10, 2026 at 4:44=E2=80=AFPM Yicong Yang <yang.yicong@picohe=
art.com> wrote:
> >> On 2026/12/10 13:50, Yunhui Cui wrote:
> >>> After unbinding the riscv-pmu-sbi driver and attempting to bind it ag=
ain
> >>> through sysfs, a subsequent perf_event_open() dereferences NULL in
> >>> pmu_sbi_ctr_get_width().
> >>>
> >>> The built-in driver initializes a single PMU at boot and has no remov=
e
> >>> callback. Unbinding therefore leaves the original PMU registered.
> >>> Rebinding fails with -EEXIST, and the probe failure path frees and cl=
ears
> >>> the global pmu_ctr_list still used by the original PMU.
> >>>
> >>> CPU PMU drivers generally do not need manual binding or unbinding. Se=
t
> >>> suppress_bind_attrs to disable these sysfs interfaces.
> >>>
> >>> Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI P=
MU extension")
> >>> Cc: stable@vger.kernel.org
> >>> Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> >>> ---
> >>>   drivers/perf/riscv_pmu_sbi.c | 1 +
> >>>   1 file changed, 1 insertion(+)
> >>>
> >>> --- a/drivers/perf/riscv_pmu_sbi.c
> >>> +++ b/drivers/perf/riscv_pmu_sbi.c
> >>> @@ -1587,6 +1587,7 @@
> >>>        .probe          =3D pmu_sbi_device_probe,
> >>>        .driver         =3D {
> >>>                .name   =3D RISCV_PMU_SBI_PDEV_NAME,
> >>> +             .suppress_bind_attrs =3D true,
> >> reason for not fixing the legacy driver as well? the
> >> issue also exists there.
> > In my opinion, the legacy driver may be cleaned up separately later.
>
> I think it's time to remove the legacy driver altogether. It was added
> because there
> were not many platforms supporting hpmcounter at that time.

Agreed, that is what I meant as well.

Thanks=EF=BC=8C
Yunhui

>
> I think there are enough boards available now-a-days in RISC-V that I
> doubt if legacy
> driver gets used at all. I am all for deleting it completely.
>
> I will take a stab at it once the counter delegation series is merged in
> 7.5 unless someone
> objects to it.
>
> > Thanks,
> > Yunhui
> >
> >> thanks.
>

