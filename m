Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3117606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 00:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AK4w5U6G;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DAj8ATAi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QFbzCniscavJoUlpcMLEfQh1a9JCIMZDDuDpwQy/xBM=; b=AK4w5U6GoeU4bu
	U3pgmn2ZWKSLs/jC3kYcXYK6K2iFrJsyw3Uq5+fURnFfvHzUJ5ilTaowdu8kjb4mYdBnklDor9Ij7
	sasPB4/eTLX+oP9QcRA9SvCyUen38zW+0BKec/zsWU38iCCCBeO6WmraK0iWt4DFMjuY/NcQvC36q
	4BGr5rkOCqHF59qcWQO3d/vMrGyJCQ/3Zm7OucdCg2S/8sH+0Ux7ortF5RbMCzeg01uwUNIDHRCiw
	K2G1WggUIpaZJnFLRiig0ks0QzhbTgLm4j5W/LtnYeZ1ds+NxyUEB1S3Rj6i0Eb5xMja4OW58dt+y
	81xycEWMD6IlhOxaBkeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeLhV-00000000phx-1FJa;
	Fri, 18 Dec 2026 00:19:57 +0000
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeLhS-00000000phT-3cNV
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 00:19:56 +0000
Received: by mail-lj1-x235.google.com with SMTP id 38308e7fff4ca-3bc7a073c26so6533471fa.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 16:19:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797553193; cv=none;
        d=google.com; s=arc-20260327;
        b=QctalW8dNTOrDn4ZGBYNTaJH6lqRGiXhfelXRu5dW1aeIZV60JnN6xc339FB5Dl/fE
         Ji+uLbeQhPzwOdjB9nlR6PFxcGTwKZYPskd6XQCJZ4qH8SUuAom1RfH14kcj8u6yNAzK
         tbNLJbfCKrDb+IanGjTrLbxB4iaS48o9Rq+JcFlQCmaKtsUnjYS9rCM6j/GKlTZR25Zo
         YesKRN1U94wz9P+hXMIJzttAoAX148t0BtqCkQRYWNdJnOC8B7QrsIpbDq+PGJd1R1VD
         iIssqiWrfTuidg9loydeufgY4qmsnvWjjRuKg7q2S0re1SiaCdcNVoz7uJHMRbK/XVTE
         evZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QFbzCniscavJoUlpcMLEfQh1a9JCIMZDDuDpwQy/xBM=;
        fh=pnkGeiTCIlP08iijFoyhV6109Kq7A+tB86Wh35TcIdI=;
        b=JuDMSxuC5XdQjmN5xZYiRyEShXKPG9IwBCdgqFzyv41MPsccUTTKp0jGK8Eaiacbyv
         yp2/Moyq0Q83wXi0Gpsj/3F/g3b5IAY72Pp5nsC7qUhUnHZR5Ttd8/khocSx1440ZwHE
         6yqdS469lrk0R/8VdpRG4qF4nLR9Q0b2VLSysuJOYuANDqweA+wW7bWIexqsfxHQBjWN
         USP3s0SllzAWRPgpKM6+o6y6Q4MzRa+Vn+o7HIQrqlR/bh/Mpsi7bJh7WwHdZc1F1jH7
         ixgxj5R70QYaustQYDVC67Bc+WNFcWRoJ5NA1WNciOg7W1isw1kV3zvLy5/h5KNG2LnA
         w8cA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797553193; x=1798157993; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QFbzCniscavJoUlpcMLEfQh1a9JCIMZDDuDpwQy/xBM=;
        b=DAj8ATAi+Af5pLUOMMRfiK0SPunUkDzfxifGdB0GIYvbf9oCPjgfDq0LKaTTYDxjvI
         Q8Wbs0x/QhUic/+z0QFUwu9hfb2+ilEbRVO7NsJufPnShtupH3Y8wLOAPWhGmYwoWu6w
         0A3g3d/Aa3AK+XfSGu/K6nAaz+ysxaXkfIjuWQQCGCVECntCheQyb0e4UTaDMIBmyUGa
         Ti6JqzIzEhw+qXON5jeV5kk/miEHI5Yqtrm/eZAgPoz3DVAT11cQASDoUIl0C4PXsSl6
         8e29t+P5JXqVejPwxsCa7nOqziuhnHwPSv2pyKjMrtTG3pWPqUEbELxMJUaRgyPKBVyK
         hdnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553193; x=1798157993;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QFbzCniscavJoUlpcMLEfQh1a9JCIMZDDuDpwQy/xBM=;
        b=gCGVUf73zUWH7inT86yXGcFIN/xt6AUSTtta9WqatGWhbTSa4h3Vr5J1Oo+USkoK1p
         RLafjJ2js6OYL0qfONf9MRSrrcsYPVBPMKh13S89W09uuqdEOJPnmQ3cohM+6FSGMAnD
         06n+/7b/e3gGMDNI+qT00xyACVtiLd2poGAVkwXhlgqABBGIMtOgk1QUOM6JQ+IOaYj2
         miliKu/qEeOP48+lO7QK5jps5DwgYXr8joKD35UJ3JUswtolRjakP7WK/XqTq/B2s1lz
         0va+ahEdYTtHHC8/kTlAVia0H35ixaeVcL91QgHMlqjDHSEU7lsQejsu/aUSEnTDzE44
         8K9w==
X-Forwarded-Encrypted: i=1; AL+hErH1DOufaFt/dRg1NkDm1KE78CY6wQY4k3mqWyqlbsbUFcLRw3gOlsiPFLE9zvYGx3IYYApXUpd7hhx1Nc254Kpd@lists.infradead.org
X-Gm-Message-State: AB4q+uG2YQhXll65pFz5/6OHFDDca+A2iIOa5BEG8ZjsYWklSZNe/My7
	RaSLrJCgv9hyhgbkYFFw8YITr2hUEFeubBAjIHkLupyQJ5QbAxQ2fmbMoRru3PLnfvA6Wx+l0o8
	BDU9hvhdcLEvvRJQOUUJB0OUjHrikUSc=
X-Gm-Gg: AZFdTZd4/tZgbT4zwvgx3JIK96NLxduJvClMO+3SXZLA1QI5zs4uraywF4P+Rh48MXs
	nkU1fKSJbRAPJlRi4IW2Vm73gZ95n2qo5LwunG0nz62jjQDA3IMry7k9wbrxrW/9PqDU64CrSoD
	8Z5XeRPE7+Vr+qYjBMtvxMy/RjYmASWJNVERtnlTg4GIoVjBm077DYCcaRQbOJU0NuR0LcsRAWB
	5Apu2gr6MVKXluipG/pW1Jtr8+PITg2zX9XXufDPiYQmxmsvvenfAjM+zofa66k6aK5eFo5Rux/
	bKbx8eRccKA2wblmZOwUolo02Sii/QTW2WqAQ5jjMH2ry3WJs/BcIt1k/OgGlIIVEYUpccRUVzU
	zPpiz8Z+fno0c8QVmnb1gN3PVrkNDCU4HWl6d3RmugPjf2UGPvZGnegjsmn8a7N3xJNgHQWuWYV
	koqmGkrv8YHRUDzofg8A+GYAMx/8IW5P8YdO3fsGoKJB6f2VY=
X-Received: by 2002:a05:6512:252a:b0:5c0:13f:9b6 with SMTP id
 2adb3069b0e04-5c55af1e6dfmr951616e87.54.1797553192409; Thu, 17 Dec 2026
 16:19:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260901193720.1066686-1-Frank.Li@oss.nxp.com>
 <20260902-wonderful-tangible-warthog-d927f3@quoll> <apmmRsFTqSIxvfi3@SMW015318>
In-Reply-To: <apmmRsFTqSIxvfi3@SMW015318>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 17 Dec 2026 21:19:39 -0300
X-Gm-Features: Aa3M54rr0d2V78Fidp90di-6MQGhRmTyuoKyOY-xG_fwDZnS8xoSH8u3xeeuhkc
Message-ID: <CAOMZO5BZjMCGUyxxJ_jbV1Q+FR7MF7VepmxAixLCmszMcDH0-w@mail.gmail.com>
Subject: Re: [PATCH 1/1] dt-bindings: clock: imx5: add assigned-clock* properties
To: Frank Li <Frank.li@oss.nxp.com>, Marek Vasut <marek.vasut@mailbox.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	"open list:NXP i.MX CLOCK DRIVERS" <linux-clk@vger.kernel.org>, 
	"open list:NXP i.MX CLOCK DRIVERS" <imx@lists.linux.dev>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"moderated list:ARM/FREESCALE IMX / MXC / LAYERSCAPE ARM ARCHIT..." <linux-arm-kernel@lists.infradead.org>, 
	open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_161955_075527_F12BFA61 
X-CRM114-Status: GOOD (  13.48  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Frank,

[Resurrecting this old thread, as the dtbs_check warning is still present]

On Thu, Sep 3, 2026 at 1:54=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wrot=
e:

> > > Without explicit declarations this triggers a dtbs_check error:
> > >   arch/arm/boot/dts/nxp/imx/imx53-m53menlo.dtb: ccm@53fd4000 (fsl,imx=
53-ccm): 'assigned-clock-parents', 'assigned-clock-rates', 'assigned-clocks=
' do not match any of the regexes: '^pinctrl-[0-9]+$'
> > >
> > > Assisted-by: Claude:claude-sonnet-4.6
> > > Signed-off-by: Frank Li <Frank.Li@nxp.com>
> >
> > Then the DTS is wrong. If this device does not have a parent clock
> > input, then assigning clock parents is wrong because it is either
> > contradictory (you said no parents) or misplaced (clock consumer should
> > set it).
>
> Make sense, CLKO may just use for debug to measure one of internal clock.
>
> The boards is too old, not sure if it is really used for some periphal.

I'm adding Marek, who has access to this board and knows the hardware detai=
ls.

