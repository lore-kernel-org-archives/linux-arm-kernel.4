Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40968606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 11:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P+RJXdt4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=js+Pfii4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EGA6HXxO4vm1XSnu5JnlILIapx0/LTD6qxlJdnHTJsM=; b=P+RJXdt45WI7Fn
	ieEO9H+6z8DkAKRdK/g5a8texWbtSQ/BE1kIhI+ERPFULAMltZ29h5WEtAzwUzcIpDSfqp8i8QIKF
	LjN5azpobWWJtZfxcgrYT3NWMnmrEHEfKE8DsE2WR4LWAsaRbhZXXDN4yV51mnHAN7IrRNDU7WRqa
	1ZJb0I2kbsq+tyoTepa8Qg5NaY7TSWahy42ruVOQkySAU94Jo7+9zlg5X11sgT8nvKAPsExQm4T4s
	DhBcEAAev0k+frLjQrVK0ieaxahfiphVwmLrvhDOpLzwzO09jSrRQqcgUUQHT78rauxi+q0lN4tnL
	PN0Qe15zoWRj5kj36m5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xat8t-00000008qVV-3E57;
	Tue, 08 Dec 2026 11:13:57 +0000
Received: from mail-lf1-x12c.google.com ([2a00:1450:4864:20::12c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xat8r-00000008qV9-21JZ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 11:13:54 +0000
Received: by mail-lf1-x12c.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so5240793e87.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 03:13:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796728431; cv=none;
        d=google.com; s=arc-20260327;
        b=YgF9OVo1FN9TeglYw4I2GrD/onPJofKJydFGetbWD+P6suaI6fSB5NKkzG/TZV9Bz2
         zgPu/c4/2iL6mSxpFM+8tMxbAaCd826MBJdfUTAdx1q+nAwSG+NRa49QcAp94OHLeVue
         QAUtR4vZLMfCmw6/0qcBLp0CRzt0UN8DWkAIwUtnJpGrlEKtgpCLPZZzqlWPW0PRsGtl
         ZJw5E/X5tv16pnvGUY5f2tf5KNgKvS+Jg4MuBGm1j9O7ztGfkRm+X/VEUoVjWuo/09iy
         buuxB/Y/Ov3xv92JjfT2OzAtcmSMPf0JnQdTMzYaeYeIzqi2ScZXr9oqkSzXY9fCc68P
         aqOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EGA6HXxO4vm1XSnu5JnlILIapx0/LTD6qxlJdnHTJsM=;
        fh=/DFQd3nEPE/nW8P9LJ2zuX7mxTq2cJvnCteqpsWeK2A=;
        b=kn/N1nZj/aGZvq5PjlwyQrmn1Sav5QriHej1g1oeciVb8kxivCzESxgCdzgqATkmpn
         cHqX5oLYLy9Dz+xGoOdmyOA+aWE1K7je9oDeIUqVT4CBI6QMtMXLcJUftMPF8jdeSUvl
         QZPlF/HZPdAGW19Zxq1e1U26XhMOLl2knVv2h7RlE/hSeqWbY1RmKYBLYkACpsh4OOe6
         WSWx63IdMzk+PGQey1UqbNanBp6ld9RPrav3wQENRVPLH7rpTAX2XnUYhtWd+vhMKy3n
         uceZXXp+K583enPXto2bnZ6MJzHgIVUDwX0oqdT12MyGinaxQdPEcHsH9P5MAcURHhvp
         c9yw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728431; x=1797333231; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EGA6HXxO4vm1XSnu5JnlILIapx0/LTD6qxlJdnHTJsM=;
        b=js+Pfii4KxTWtwRzzQc1OPxf0WjGoEzcPCnmgJn9p8LoYtevI/W5ycqMBJaGbowyjy
         m8i4uL3tvqAbqVpbDM865lGszNln4Uq9atA+QY9AiTLMaQKV4PBvMXGePoCtlv1TWbIA
         Rf5aT2dsA2CvumjwwSdqqcop8H+XJ0a2tqE6UL6DCpz7Jo3nXooVK7BxijarVx+PF0EK
         pxbm997WZ/vp/AYUQauWQvRsscHo9Y16vP65Yqe979mLMvRBxZNLW44ughrM8WXEtT4v
         QfqLdCuwc+HL3+XznxerDYpOOa6GprL7acZl9UxYvJ3o5oJOmFpT5yWY4QES+OZmFgS5
         3fFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728431; x=1797333231;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGA6HXxO4vm1XSnu5JnlILIapx0/LTD6qxlJdnHTJsM=;
        b=FDIg+6yA4DadSgsjT4SpaPjbKdbctf65q1CJgn9D3fKg3+joo0Xg/C0r+a6hrLMv0C
         lzQyxdmxRUuan8v9EpMt7b8KZLlaAYNXyvBg2DQbIQ8yR6WVa3urMFLHKKC5LnCmalnb
         W549T2pXi32DJovv6XzG8RSnS1772EYQNyw7NNT2p8PosvYtjWReONG95lXzkRMXsj4v
         JMoaqJS5eo40ORFglmZnGJxh2hqdYQ+JwO33w3ek90eRZSyorDPqf6AMzVrOPrZuO82j
         wkCNnNkSssEtechmOk7aLNNlJNckLg3onA6/WwfXmRN40WSv6t+gtpJ5jSP1vrpoXnrj
         Z+LQ==
X-Forwarded-Encrypted: i=1; AL+hErFPRhhO/EBX3qZrPp2sMGKH7ZhnrWJjQ+poYaXdB3MVcSkauOdEPBllfAbdg9qoYbcqB+4nSZc5hH0gaiSFWSdA@lists.infradead.org
X-Gm-Message-State: AB4q+uFiXKhGY+h8mzRio5+UwUdSDvfQn0kiy3Sctlv/zyaZ28fm3bdv
	81FFkb/dkWacqb/HekcXEoxv0VkVNzMm0ekJadQHjS2Mj2DzIWF0WkcQvp2NGr2sUJY53qo3Do4
	muokwrtX8QK8ldWQAnTt1jZVypooFi/Q=
X-Gm-Gg: AZFdTZdYwPCRKC2dD7RElRWTH+gjQV8O04XIuTUjfVpb9BRZrFl4B7T17mGqT2S8ckJ
	P9Zytsxs5YrKER+OwljPsd1dK6OJXvGsG8a9A5WaOgOUwPm3DJY2ZiNTR6cj6S/RM3AQxgKLWoU
	IuPbA5FoG//+UiTmX9XrG+DQjaJ9uvQdU/f0kbIKqp5kl0RyP9kpmXxsdHrPWbGUcrSoC3t6kVV
	Vuf6kU4WUB4ZhQNr1rDuhamogXSit04BxUXI1AGIm3FPYHsliYni2gd31U6iCeptXOdu7YWSZPy
	+MhftrWQepr6fZhLXIng1nm9OCKzJElJzsnnbu4lRrWngBd5YlbvGd+YEo/K35Mxo3dm8WwlgLS
	3OKcbqjGq1Y/Q9ru2Rr/XJYg4EJcx2KLQTIw0gTRVi1zIxCGHYco7M4j1Hd3ME/dGLwibyCZEgA
	s1a3LLImXWzbHC4pM6TmNNm9q1XQ==
X-Received: by 2002:a05:6512:1095:b0:5c1:ace3:131a with SMTP id
 2adb3069b0e04-5c3861efdffmr3031228e87.48.1796728430757; Tue, 08 Dec 2026
 03:13:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207193010.158276-1-festevam@gmail.com> <axcRKv8CICV28Zgz@SMW015318>
 <CAOMZO5Bk1+kgr3Kfn=oeJMHC=QqLYRqvL9vq0yX0LLMd+zSBxg@mail.gmail.com> <axfMG-xfzK9O_ePQ@owl5>
In-Reply-To: <axfMG-xfzK9O_ePQ@owl5>
From: Fabio Estevam <festevam@gmail.com>
Date: Tue, 8 Dec 2026 08:13:39 -0300
X-Gm-Features: Aa3M54rbIc7s33PColT_fm-I03wEk5qIqG7rTAu_J1DJOithUJvSseCZIdJtdiU
Message-ID: <CAOMZO5CyjSbzF8fS2BwKBUT4K0wyP-17qeV2qEcmTeGNtAWStQ@mail.gmail.com>
Subject: Re: [PATCH] ARM: dts: imx6qdl-sabrelite: Remove undocumented 'gp-gpios'
To: Gary Bisson <bisson.gary@gmail.com>
Cc: Frank Li <Frank.li@oss.nxp.com>, Eric Nelson <eric@nelint.com>, Frank.Li@nxp.com, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_031353_538271_87470EA4 
X-CRM114-Status: GOOD (  11.85  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gary,

On Tue, Dec 8, 2026 at 6:21=E2=80=AFAM Gary Bisson <bisson.gary@gmail.com> =
wrote:

> The camera module was a KLT JAL-OV5642 V2.0 module, with a daugher board
> adapting from J5 to the KLT connector. That J5-33 is actually going to
> pin1 of the module.
>
> According to the module pinout, this is the strobe signal, which is why
> it can be removed as neither the driver nor the firmware support it.

Thanks for the clarification.

I have sent v2 with your explanation and Acked-by.

Thanks

