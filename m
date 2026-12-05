Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61CF606A689
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 03:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hMA6+mt8;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hymadnXG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X075PbeFgkOQ+wZ9nlz//bCgmv8ZmpQAC4DoeuQcW9w=; b=hMA6+mt8PVJHqU
	mQJRrhT0FdyLzO0oDOapkfJCGXCU/JsW8RfZiOxhkdSFf2HhNMiPeM19OCBOWZZigxx/SENUt9P0b
	mBYkie2zsBU1FMx6T4O8CW9SjTS0wsB9iTDbMWxHKrBY8YpZm+4+BQSibyDJ3rG6W2P1f9wwN+hxA
	xG1l1eh3/52vmBOKwbKuvXXx1bsev+F6fi2oHWCzl14ugW9dDh/XQ37wcBU+4OmJFVshEhhP+dVyW
	yseKOsawjlWvthOuzrgU9t3EeCdxPfmqYbPlCQctZtJx6juNreuZe6zlc9oy1B4vMegPBAvRmjSkE
	zXHWGqfNSP8qB32G2TVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZgs5-00000001yZA-4AdN;
	Sat, 05 Dec 2026 03:55:38 +0000
Received: from mail-pj1-x1063.google.com ([2607:f8b0:4864:20::1063])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZgs2-00000001yXh-0ye0
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 03:55:36 +0000
Received: by mail-pj1-x1063.google.com with SMTP id 98e67ed59e1d1-3b402824d07so1001229a91.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 19:55:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442933; x=1797047733;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X075PbeFgkOQ+wZ9nlz//bCgmv8ZmpQAC4DoeuQcW9w=;
        b=FekOjTthsoOkPID+QXNW4Kk3tfvP22XfsiihonKbxXgcL5no4uoYS1TOqtrSt00Wvg
         QBQ3RsV5qv/SCmow2PJbDzLkLlxr+43He0p6QkdKhXh0cWOtT7ykoTJtbE0Ckly/lM1K
         5RZtawjJk69Ffu5vazS0FAAYZYlalSTjmttQ7G7MArjP/dAamWpcW1BUVaBOIcM3lKN5
         00Y7Ye5E+Cx+W30V9Z7Y9UnAK3AgVhd3O0Anmhx8sYIagOQ80idmDkPOvEFdJl0lvOXi
         Qr/zRSw9fqHL4cGVD+jkJjGLl6BNdJPfVtckDOTO9sdbAPfmI3NfDuscxnbr56eBVjjK
         hUdA==
X-Forwarded-Encrypted: i=1; AL+hErE46X5LDeayBQflvvwVhtNmcqV00dpNVvJClzMly1Vt5E9LDdy0RTCD3F5d5HQZ7pJ8ahaA0TiBBLfxiXn2kk8o@lists.infradead.org
X-Gm-Message-State: AB4q+uFtqQUnwDPs+Y+Y5MXXgx5HMFVwyDj+U4BVGl2IKbsu6YNFlcsY
	7H4WSeMfDBvtWez4XOYDDJD3FvJA+1QrdG6QR9vpnERehNRmx/yTFavbCPmNXxwjUnw+SkOB7Ge
	WIXiZT3RjbsySQdNE6fh2Td+FTNIKZOg07iHDSA0XZhKglZRLS5eHxLaNfDwvxR0u4XYMiQtWWp
	pKtseh2wx5B2WFvhxvp1UZIhBsKw2BOVcCQ3fR4GUuraAnPBGTqJx41PDz4NArfRt4MZdWwd6OE
	hScvK89kLbT4Y4GA0HGrF4DsawrIHyuZyU=
X-Gm-Gg: AZFdTZeQ6+WL93w36ur+itIQvXcEA4KJp9H8KzCap4MrGo97tJQFDdkFSXTO937uex3
	qeFU6MBRJuHNV4ePogZCVp1Vr4pywfta8fliRbuVhwBpp90paTbBq5QAU7QsRFI1VdaLaghpa2M
	U65FvTaLWBWCqgshp5VKjsQE4Ef+HLcPmtsEJDFbkHOXW/YmdA8Cb7w5zcYoit215sZ1X4QI+uW
	c53b6oKKyCs69GpJ21v1XazBmvrXdx/6Xl/9klK3s/mGqi1p4wfLAOsbkNqmd6yvr4fQGONz/2a
	dbjlPlNzNLoPA4UOnQebQmNsTDyqdULEC26n6x1tzZlLdg78lJMlL71lk+jEC+MxU3NqhpeYF3Y
	D1M6t+dmmzZbgP0s8tM8nLjhmYncaPhWaM5EFrzUOCzOUc1fJGA5mX2lQzYD4if30wGRKy5U4Jw
	hBfHdtc9WJkaJNPJiJrEMwJm/ldSg0WD+CnV1kF2En
X-Received: by 2002:a17:90b:264b:b0:3a0:9640:803a with SMTP id 98e67ed59e1d1-3b5e0549873mr3551981a91.5.1796442933382;
        Fri, 04 Dec 2026 19:55:33 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5ddc55a30sm2818487a91.7.2026.12.04.19.55.32
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 19:55:33 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93909014c85so281914785a.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 19:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796442932; x=1797047732; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X075PbeFgkOQ+wZ9nlz//bCgmv8ZmpQAC4DoeuQcW9w=;
        b=hymadnXG6kviZPJK0DFyGEyVAyVD2Ur8mWXY1dW0YrBHZtd0o5qJR2uyzPLEwI685D
         /e8pFyye6dLZQfmOJnKY1ohHyHz00/ERP7rM+reTDZ8Wa0MfMiIyK0DiEmy1nIvD2Arz
         3R1WdvMBEhMBDYUzzaS9IUqQ1Hd+C2faz0MPc=
X-Forwarded-Encrypted: i=1; AL+hErGkuThSc6fUip7Ox87eAwdtLMftMaUye2z2/JzOGz4lCmAyYbPNH0tJJKPnMXCqAvZFfNS2wfLNf5Dg/ebfDJLp@lists.infradead.org
X-Received: by 2002:a05:620a:2a02:b0:949:5c1d:c9ea with SMTP id af79cd13be357-94a82f250d5mr659593685a.71.1796442932274;
        Fri, 04 Dec 2026 19:55:32 -0800 (PST)
X-Received: by 2002:a05:620a:2a02:b0:949:5c1d:c9ea with SMTP id af79cd13be357-94a82f250d5mr659591085a.71.1796442931890;
        Fri, 04 Dec 2026 19:55:31 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47cbb6sm394593885a.7.2026.12.04.19.55.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:55:31 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: broadcom: bcmbca: bcm4908: Add DT for TP-Link Archer AX6000 v1
Date: Fri,  4 Dec 2026 19:55:29 -0800
Message-ID: <20261205035529.415407-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202100006.157858-3-kudzo51@gmail.com>
References: <20261202100006.157858-1-kudzo51@gmail.com> <20261202100006.157858-3-kudzo51@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_195535_267761_AE280131 
X-CRM114-Status: GOOD (  13.03  )
X-Spam-Score: -2.2 (--)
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Wed,  2 Dec 2026 11:00:06 +0100, Kordian Chmielewski <kudzo51@gmail.com> wrote:
> The TP-Link Archer AX6000 v1 is a router based on the BCM4908, with 1 GiB
> of RAM and 128 MiB of NAND. Describe its buttons, its USB ports, the four
> LAN sockets on the SoC's switch, and the bootloader and firmware
> partitions of its NAND.
> 
> The case numbers these LAN sockets in the opposite order to the switch
> ports: socket 1 is port 3.
> 
> Port 7 of the switch is left out: the crossbar can connect it to the
> SerDes, which leads to the 2.5G WAN PHY, or to the RGMII pins of the
> BCM53134S, and bcm_sf2 cannot route the SerDes yet.
> 
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree-arm64/next, thanks!
--
Florian

