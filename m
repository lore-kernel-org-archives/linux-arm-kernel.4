Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C639606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 08:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PCHCM9ZP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G/WRWyK1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=; b=PCHCM9ZP+QC2gGtsRCMdQz6Yag
	BqID3+znd/5bzhXtvEgDrIvIutTnx1RM1gUkhFA9sZJ7cPtTcvYDmh2zCia6vSo/PH7yX9P4AzR+I
	/5Ht0yCvMqLiltxBDSBJ02pUDPfMN3Rt+uuxkOr22yGxxQOYcHdtyWwe7tbHmb3KfXKz457BMRO7v
	o0ke+jU4WZadGmk18YHD4VGB30pi1fDkrJMdcdjFeLFvQ+GZYE+zLE45cyDhmmvRRvs2/fEdnY21W
	66es1p9E1rnzDmfc5gE/Oz8VbhWNYPT3Qe99xZX/zuo6uJX7JOBzt1NsJQESD+EAfIwbMwbCVPwCv
	DQ0IUxHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXab7-00000001hob-3YdO;
	Sun, 29 Nov 2026 08:49:25 +0000
Received: from mail-qk1-x734.google.com ([2607:f8b0:4864:20::734])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXab5-00000001hoA-36Bn
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 08:49:25 +0000
Received: by mail-qk1-x734.google.com with SMTP id af79cd13be357-9496577d4c4so1082518485a.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 00:49:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795942162; cv=none;
        d=google.com; s=arc-20260327;
        b=b2c3KBHD2FE011BF7GV3Bxw3hBXs4L82Nls2ASC5vOW26qWTZ1231IJC7spiwO7ucT
         U5UQtXGeD8enz8u2LL8HhZXS6rLEmXNTuYT9iJcnwZ1yidHdjzdcQb2WA+TjrhCfomkR
         uWqUUdUk+XlSWH8B5wKdU2TWUnXpN+lQqxIX9ViIB2vHAuZKTDJY+5jsYTY6NfgmT3gY
         WQUfhqmwHih7KNI0slQsWNRUhiEZZ0rphP8rzR4LMP+xfY0iEb0MyIsOZlr4NSL5D0U8
         2gdTlYHZE9x8LtEFKiQKNv9Glq0qjsPtUfOOhiPhQ5/CmSLlzBrfZH6XhHtm3fGLltxT
         tNzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
        fh=JanhRDaFJmboW+YjmaCFtmKYsJ46p9D9+vOxq/fXkc0=;
        b=NXiiOdVys8nnZZfCjT8HY2WDSCtAuCxFRMHA6NZcm0SuLklwm+ElXR+V8LrfLYapxW
         ZYYovG6Kb3KmGUrl3xYqXHHx4f8zEtCmz+bKsmONXziWNYiXdyURhYyx4ND9xbDDTWKj
         youDzqpu62yimPqcBG/yPEci+LXNy6YGTg4WAn3zhH3zwxmw3pv4VG3VR01lbHZoOZ4V
         0apVzNo6Y2YreR2ajMtvqv4llZg1dcj4EBIgEzW1AZIHd2vxqqF82IvDxUY8Ys7Cm+tF
         +dNmaf21+G5n+LD96fORa/fBrim/nuAxqMPjTCygexT7MUDyeL+SwbcEOa8hrTLsMH7Y
         +gGA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795942162; x=1796546962; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
        b=G/WRWyK1aVawlOP5pqkYSHDWKVS1KWBcEOHYLbau/5HaUu6gotncsxwixBJ18Tpc18
         YjGw6qOj3eMQ/JRBjhjPpw67iaPVqIIx1EGZhdY2NJvAB9iTLXtr990PJMh7u2IBbIc3
         yoEFuxcsCj1CnLQeWICs0OmE8RYBFtiATdse+Mp8vBGE1jNAcy6CfLKdWLzrD/L3hZDn
         CzPTAnBN+JUAEDQvCaPZbiz+pWts1mQr1Jkqmx/u/9ftwZms0DY4dxFhPxl/VM/97BbI
         7yyLXiWxuPLLYsWFZTibMsXPOKQruvaDtcog2zL0biurWjS8/Vk1RC5d4rifQ3PschbJ
         8c0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942162; x=1796546962;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RXWg8BhiV8HMPIvxQTv75Vja8pLffqLkgqBwU3MVL0o=;
        b=ECl6u+pCT+luhK6H928nZQ1CFCNritmwheuAvtjbgvNz3XPRgSbJWfqEKL3Zrlp9li
         uqG4eVsmHdVS0e9K6qCyiL/sF8Wwm5ItDmaeeDq3ecrvEN2wqzlN4cxNzEHYX3GN3Tgu
         xjYWcNah8qQN1t3/2GbJWi7CYdFAqUVorSG2Yex3+6Z/G7wbqDWhwPtOFVX8dt/QVt0R
         OsFrzp1tDuirEeuwPYnaEpJX8HcF/6FZyKAfuazqeGyD9Gvu3x3b3UpAUukFnCnM9Mvi
         ++dH7xpYd7SNAtFR37iBeIVin2+c9obEExLOyCfic679ZJfmw+qGKEk98hN///bBcM4Y
         lIIg==
X-Forwarded-Encrypted: i=1; AL+hErEZAoJLsaSYjoXmfwdeQjtWFgetyHGafvYCDlDUoTAmYGRWKGVVpX3eLgBXuKF0W8EfhUTKOfOyBg1l/G981MTV@lists.infradead.org
X-Gm-Message-State: APuU4Z9LsQhZm9HJ3nw4WTphY9k5Stm4EMvDxZj0Poz46H1GIuUU9LLd
	uVL1KZSUKFY2SDKnvOV4vUPSabhMtBYgm1fUg+YdgkEzgThdby2Wg7/zafhkyszsiEcKve+76vx
	UjAZf1te8PXjUa7+gW197/7XsXNyXPPNHURcsQVAL0wVw4cwI/QJPPu+7oA==
X-Gm-Gg: AZFdTZfad7XLZFHCLTeEF0tgfsVN8M9WrimBgSxwyzZxAafQPJE74odd5qm5S5AJ5OW
	CklZdnsWu1uCImUrapdAZCH7zuMh9A2Kj/yuwD+CA/c0Wf4ijHFxGkxuivTbljBdkW2ik99mCUf
	s2fUYSNUbW3ipSLuleO+AMwBOf2U3CBA8vtp/7B17nfkxIpGSvYEhL2eepD7hzvx9LOPb75gcHy
	JtORbuXAUagMa/B3T6d28D5IqjQjY75yEqKg0EnIsUN165bPUEOzebpvy6NFj2SyN+ndLg7FPOw
	EdFW3Dq57R0mwovVdWi/W+Cy1IkzR/Sz6Ek/EBSr6a/LrhDm1r1gxY3N7EATKUoZCuX39R2Slbj
	14FoHt6tLobbYNqQa6B5H5hBWXBcPXIgNPlla7gFYziJDIx+QcsQDov/v15D4J54iFsbmhq57f+
	/4fy+RTYwXs+GL8495G1Y=
X-Received: by 2002:a05:620a:29c8:b0:93f:2bca:2cf0 with SMTP id
 af79cd13be357-949baa09d3cmr5138971285a.35.1795942161665; Sun, 29 Nov 2026
 00:49:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261023-thames-v3-0-3ab40aa17157@tomeuvizoso.net>
 <20261023-thames-v3-2-3ab40aa17157@tomeuvizoso.net> <20261026-illegal-gifted-rooster-047a1a@quoll>
In-Reply-To: <20261026-illegal-gifted-rooster-047a1a@quoll>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 09:49:10 +0100
X-Gm-Features: Aa3M54p7GJ5Ss2cjXAcaMR3h4-G0ruol84bIbd8RXtmKmjpssIV0-_V6Q9_Kr50
Message-ID: <CAPsqS2Q=ykF35p-W0QQQYKqt6VoZYtux2QEZU78Ys7gb-1iEbg@mail.gmail.com>
Subject: Re: [PATCH v3 02/16] dt-bindings: remoteproc: k3-dsp: Allow a second sub-mailbox
To: Krzysztof Kozlowski <krzk@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_004923_888759_05F75E20 
X-CRM114-Status: GOOD (  24.45  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Cc: Nishanth Menon <nm@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, linux-doc@vger.kernel.org, Kees Cook <kees@kernel.org>, Bjorn Andersson <andersson@kernel.org>, linux-remoteproc@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, Andrei Aldea <a-aldea@ti.com>, David Airlie <airlied@gmail.com>, Sumit Semwal <sumit.semwal@linaro.org>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Tomeu Vizoso <tomeu.vizoso@gmail.com>, Tvrtko Ursulin <tursulin@ursulin.net>, Markus Elfring <Markus.Elfring@web.de>, linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, linaro-mm-sig@lists.linaro.org, Chirag Shilwant <c-shilwant@ti.com>, Beleswar Padhi <b-padhi@ti.com>, Jani Nikula <jani.nikula@linux.intel.com>, Shuah Khan <skhan@linuxfoundation.org>, Robert Nelson <robertcnelson@gmail.com>, Randolph Sapp <rs@ti.com>, Mathieu Poirier <mathieu.poirier@linaro.org>, Tero Kristo <kristo@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "Andrew F. Davis" <afd@ti.com>, Thomas Zimmermann <tzimmermann@suse.de>, Krzysztof Kozlowski <krzk+dt@kernel.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Oct 26, 2026 at 8:49=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Oct 23, 2026 at 08:39:27AM +0200, Tomeu Vizoso wrote:
> > Allow specifying a second sub-mailbox that could be used by the firmwar=
e
> > in addition to the first one, which is taken by remoteproc.
> >
> > This is required by firmware that doesn't use rpmsg for their
> > communication with the Linux kernel.
> >
> > Assisted-by: LLM
>
> Drop
>
> > Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
>
> DCO mismatch.
>
> >
> > ---
> >
> > v3:
> > - Initial version
> > ---
> >  .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml        | 10 ++=
++++----
> >  1 file changed, 6 insertions(+), 4 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rpr=
oc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > index 278b88b7f906..d6319c8e96f8 100644
> > --- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > +++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > @@ -51,10 +51,12 @@ properties:
> >
> >    mboxes:
> >      description: |
> > -      OMAP Mailbox specifier denoting the sub-mailbox, to be used for
> > -      communication with the remote processor. This property should ma=
tch
> > -      with the sub-mailbox node used in the firmware image.
> > -    maxItems: 1
> > +      OMAP Mailbox specifiers denoting the sub-mailboxes allotted to
> > +      communication with the remote processor. The first is the one th=
e
> > +      remoteproc core uses and should match the sub-mailbox node used =
in the
> > +      firmware image. The second is optional.
>
> Instead list the items with description and minItems: 1. Don't repeat
> constraints in free form text.

All feedback taken in v4, thanks.

Tomeu

> > +    minItems: 1
>
> Best regards,
> Krzysztof
>

