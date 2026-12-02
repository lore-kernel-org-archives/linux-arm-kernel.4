Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29164606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 03:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1OfbaNQF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qL9l6htg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5LStjpRdlsUQZ9fdHHXgSvA78Z770WF0LDZ37+oQGm0=; b=1OfbaNQFVxb1Wu
	x2kJOGn+9nFHf2l0XGBrwEV6sYP+HrCtS1cJIF2kiz8vS40cLkblXUAg4rTTlPp7zdSREwB+nQnhO
	YVpig7CsKl4qNwdn4cs59NAWJHfmgg49lvci5XiEACitROEWpPpB/tXoE34hruqIMmbEeABOl+lCB
	XmUrrSxU15jDftA1xG5a88fTJbEduPPEIrV+HAXCaaCyIFX0IWU9CvWUAK4DimsBGbwL+bDspDBUE
	71nwb8ckOsBeDcu9n+ShxX0Eknfq4ierr0/cPfOPDjfUXAR+FNNuLcLGxMOl9apmIKsZCA4jG24IA
	8Bn99qVeYwPAPRg/9Nng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbGn-0000000A7bi-1mxE;
	Wed, 02 Dec 2026 03:44:37 +0000
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbGk-0000000A7bM-0pB6
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 03:44:35 +0000
Received: by mail-yw1-x112d.google.com with SMTP id 00721157ae682-8b315dd057bso78087067b3.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 19:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796183072; x=1796787872; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5LStjpRdlsUQZ9fdHHXgSvA78Z770WF0LDZ37+oQGm0=;
        b=qL9l6htgv3wiudJDd72inN01o1hR9jreDlNNdOwpuBFqIsYpZsm0db6EB2jyGRvsaL
         rt7J2ry0D1ZvAlpbsuWXUIGPgqYnGOr+opLPUPYogNhkN/c8OtEN+xbY2FYBqJqH65Ps
         jdnz7CYU37WRwWoPuGKOR5C1gobcEFpmbfhOydLXApjHlxod7uuuZQS/5wkSt6fm5jNO
         O/BtaCHCSjzVmUWPOkkXgd4r0KjH0ABto1XNJNS3sQ2n0mQcXgNFHqgVJl9Fe9PcUYYg
         mSIfSfGP0cNoG9+E/MozDFn+VwF1WzxkKlvOrQ0zSliwhLFYdYRKrVaZ+7fUuvKQfGZi
         OG3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183072; x=1796787872;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5LStjpRdlsUQZ9fdHHXgSvA78Z770WF0LDZ37+oQGm0=;
        b=W1MgNeEJnf4b+qG+muWPao4ETiMwce/9MzuTaFPycSkQQSJioccK165R0luHow+GFG
         /ztuam9TPa3Vqv6PSBp5dNWvcFr3M3THnpU5IZP9bKHdVVeWWSM2TgstXEHsy93OdbAS
         gdf5r1582UBEOucXLao+FmDJ/0Bmh1FpfSQ/ZXr/lxZbu6hPtXvAQKLDISoJgVBtJrbR
         ScjAYpET0BodtTKv20qQYO5389YkT69sN7/+dpNgH4Bs7rGXico2MOd0b4XfUT0tgoza
         CpC6DsM7phb+jWvHvFPPtU3lL5nT1RXIJSgnGebQIjLuJk92mqLLIT6jma3tI1FPvfGH
         MWaA==
X-Forwarded-Encrypted: i=1; AL+hErHnUdigQSnq3WftIiPCdi/FOuUNDgAKwJmcL3rFv+JNOm1GndzVUd30oKe8E2B6U44EWfIXpUqWF5wm6eA7bFy/@lists.infradead.org
X-Gm-Message-State: APuU4Z9VWuzrj5FQKdZMIZh+jkyE5BLIEoswyfgvT9iPNqeBjg6XGdqL
	DEPymYkqDcLCwYAlIha+kVeTQfa3V1StITmhE1DiwKKQNvKb3UbuSN7w
X-Gm-Gg: AZFdTZenGaHH5DlyPDmHI19SgtHOcHJepIcD9F5/2wAGwdkU2dDXtFz1RxVCcdn9gzP
	oVm3HxwTxydySPTfKhnkHRfWyKPISNC7fxflZKdV8uIgR2rbhvXvdvbj2WXaa80iAhg0j7TyTgc
	JzvHfuaZZdF4aWvXRf0+tbm4Ro6mxLpjmJ1LDScRjKz+nAtmDnW91hcCHS4vJQrtqr3H5JcOBnO
	iqEcoBHk+fK72KsNDkLVLqiNdndAzYKsotpzUjAziC1C/8WIIILHVW9eyEdFxeP77v6oOYSYfpj
	iaLH0f/eSkriPiUHZkE+gmjDvFxNsKlMrSqzR8St0EIcjwcztPcLZf5RzeIdFnjqKev6bCAWm4/
	ttERUhA/8A+JvJanA1xzsiAmZCnOvAlOrYDItP0az1zK8yOldTf0V/40jJea50nGshYeYycu43u
	vP4nAbrVZO6TK861eA9IRrg9oYONKxSnmy9Fpl4A1w3YPY1fE9OweSHw28yBVVKKHzK2Zb/GFJk
	wPFTY7TJW1yPoQj5lo0O2SPXsNH+P8eEFDk/EF0pZMuV8GusgF+syT0e+vVEHlaizAyt4l3BwFF
	FQOSQkA5GL/Kv4XL3q7yp88ESy3xcxODzGcrCAU740y6kBj3i/K0wvBgWivR21RUzxj1y1M5ics
	y/AhxC2quhPyokosSBdRznwjz31uYKGPwiI82yw+Fltr5/mlG
X-Received: by 2002:a05:690c:3010:b0:8b4:f787:a170 with SMTP id 00721157ae682-8b52044088dmr187629237b3.13.1796183072545;
        Tue, 01 Dec 2026 19:44:32 -0800 (PST)
Received: from zeppelin-x.sky (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202fb08csm149614867b3.24.2026.12.01.19.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:44:31 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Pragnesh Papaniya <pragnesh.papaniya@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org,
	cristian.marussi@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	sibi.sankar@oss.qualcomm.com,
	myungjoo.ham@samsung.com,
	kyungmin.park@samsung.com,
	cw00.choi@samsung.com,
	digetx@gmail.com,
	thierry.reding@kernel.org,
	jonathanh@nvidia.com,
	andersson@kernel.org,
	konradybcio@kernel.org,
	rajendra.nayak@oss.qualcomm.com,
	pankaj.patil@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	amir.vajid@oss.qualcomm.com,
	ramakrishna.gottimukkula@oss.qualcomm.com,
	jia.yang@oss.qualcomm.com
Subject: Re: [PATCH RFC 00/10] firmware: arm_scmi: vendors: Qualcomm Generic Vendor Extensions
Date: Tue,  1 Dec 2026 22:42:54 -0500
Message-ID: <20261202034358.38384-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260724-rfc_v8_scmi_memlat-v1-0-cb732bcff1f4@oss.qualcomm.com>
References: <20260724-rfc_v8_scmi_memlat-v1-0-cb732bcff1f4@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_194434_285693_71948F14 
X-CRM114-Status: GOOD (  11.33  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pragnesh,

A data point from a Microsoft Surface Laptop 7 15" (X1E-80-100, 64 GB),
on a 7.3.6 kernel that carries this series (SCMI_QCOM_MEMLAT_DEVFREQ=y)
with the stock x1e80100-microsoft-romulus15 device tree.

Without the protocol@80 node under /firmware/scmi the memlat devices do
not exist and memory bandwidth is capped near 50 GB/s. Adding only

	protocol@80 {
		reg = <0x80>;
	};

gives (STREAM-style test, 3 x 2 GiB arrays, huge pages, GB/s):

	threads   read, without   read, with   triad, without   triad, with
	   4          50.5          107.4          41.0            68.8
	   6          48.6          116.5          39.4            72.2
	  12          48.4          112.5          39.1            69.7

One observation that may be useful: without memlat the DDR clock is not
the limit. icc-bwmon already votes the top step under load, and pinning
the DDR through the qcom_aoss debugfs file shows read bandwidth of 17.3,
25.7, 32.3 and 50.4 GB/s at 768, 1555, 2092 and 4224 MHz, the last equal
to the unpinned result. With memlat the "ddr" devfreq device reads
4224 MHz in both cases, while "llcc" goes from 466 to 1066 MHz and
"ddr-qos" from 1 to 100 under load. So on this board the missing part is
LLCC and/or DDR_QOS scaling.

Others have reported, in the Omarchy tracker (omacom/omarchy issue
18254), a reset under GPU load and a black screen on a warm reboot into a
kernel without the node (GMU HFI_H2F_MSG_GX_BW_PERF_VOTE timeouts) on a
Yoga Slim 7x. I have not seen either yet and am now running the node
daily.

Is the node expected to go into the x1e80100 board files with this
series, and is the warm-reboot behaviour known?

Assisted-by: Claude Fable 5.2

Thanks,
Felipe

