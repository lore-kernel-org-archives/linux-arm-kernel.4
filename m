Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA363606A681
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I0UOku6a;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UBP+VXm5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JrjxSUWB2pvzfxufDHA9e0DuTxp5P+bMbmQMxacb9Zs=; b=I0UOku6ayrlyL6
	4dM2K2knyQI+XQiH0FThTZiUzqgENQLwy0p5hB4HqeHfthkLw2sWaDspKugTvJtwRO4y/itMJ4+hK
	tnSiDLbHN9epScfzINBYjJI4PKmrT/kKVJpV/tg9M1adRd6peoeXoyCNseTnZCE4iygxmwyFHU9wc
	SBdpcroxbegjhNryKbUE5xinMvzuIHtg/nJOed6ufNuOVr8E8dsM6Qe7BZsB7/JOOHfBNQkaEU2Pa
	etOiUWqvhSI/s/3gp9LztAjMcBc957UF3avcMLOqIRPk/vV2/bXn/UQgxl+XCIkQHERen7azi8+vq
	nDQ3wX3nt6E7ElIb5ung==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSO-0000000AENs-1XwD;
	Wed, 02 Dec 2026 05:00:40 +0000
Received: from mail-pg1-x561.google.com ([2607:f8b0:4864:20::561])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSL-0000000AEMT-00cZ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:00:38 +0000
Received: by mail-pg1-x561.google.com with SMTP id 41be03b00d2f7-ce104b9bc90so487218a12.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:00:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187636; x=1796792436;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JrjxSUWB2pvzfxufDHA9e0DuTxp5P+bMbmQMxacb9Zs=;
        b=ib4Qmdr3OJRZqMsdSI365mOtuFHq896c4cFZ0M+8Cvwvv5sj+apyAfM7bAKagcWIr6
         pb4GGGOSNHHclrnmrgmkdrSwGupaK4mWLIaXs5LbY9W0ZGhtecTCGov3sX6N5/Q54afc
         Mv1OD9TJxDb5gaQfIDTlUdf1o6fWKKWSoyhxraN2wnM4nZFdC0rGApF3dly3FkQiyhxc
         4KZemiDJo/CXErAlEleSqFetcE4k3h1hJvaOXlJqY2Y2cEzIMXbnUnatoHE5ikZ0YCkE
         7T5zTS/IG7UcYY8xvOGZXgYxwBX78PO3ky1pxQTPf/ezJ0/M3sbrik6x9iQkSRVwJYdG
         yhSQ==
X-Forwarded-Encrypted: i=1; AL+hErHup64ASU1c2kUIjKOJz11gdBxxsgx7ik8oPEXRIYZc3Gn1Kvz8xGNMGixaIaaM+pFvZ6/Q0Gb7JGWt65HZOzdy@lists.infradead.org
X-Gm-Message-State: APuU4Z9Jc/9FIDC9kqoMzoatt9jUdB00H0UlrZtHruUZeHy1My7enQY9
	kFc3sxJcV5yWpnAj7oMmRpE0KYlMK/FQNaDfS43EvWk9VDIu/8RAC6U0WI91tZc1v+3gaMOvDYa
	rMRpb+5i0vQqxm7iM5nplnIChPRrNF8N+YJJhIoQHpHNeC+1RXNxCpUAX9+2dGoCesoUobGxhg8
	DY9CNzFwqHfp1CTSt1Li1rTSSyFpNd0tyaG0mEZIsZH3IrAghBWd1u6FEMXDHRDlOpLdupjBuWh
	7+w1ZN/HsyH+/dJjF7wOb6OKZo7Kywpiss=
X-Gm-Gg: AZFdTZc8NUdCYWsKhCfK6TAOyYqqbLYl/m95HWibHCcxwyzTpT71DtT3zyoL1fRPIA2
	Hp1fyFxolfbIgKAqlsHqQlT/u3rz+k9YoHY2XufSLZj+1LxsPTYPud3NkxTsAJQjiQCTtbu+j+w
	r+38lRxHso4mhl1ObExjNZUCoLtKwFU4anhu+MVExakWh2xOjTJ8HVJJ/Gno1m/gvB3TSabAm8W
	AbeHsHP29oiE2ZORJG3bp5D5LswDBvJlUlsSSxb0IITFz7EmO1wcBB6daywV7FGcnQdLj9w0dIS
	rUkiiuQl91DbIapbu/AM17aRKxpjTAB84rIrL5C5COygPoFx7UnHYMcbzJS5E35DAtjiv58gEle
	Api64QzzxpZsAuo7hpmcQyDOtiNxjRziMATdZai88ATHdYI6gq2KUD/5hFw+ef4ys1QHJ1+zZsO
	WBUoTAQ08kXipeejOpaY32kAoTU1ckWITZCFdW2vPZXNk=
X-Received: by 2002:a17:90b:1dcd:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b41c8d9bdfmr39289736a91.15.1796187635690;
        Tue, 01 Dec 2026 21:00:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ab582a3sm25138185a91.0.2026.12.01.21.00.35
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d322fcso455897985a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187634; x=1796792434; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JrjxSUWB2pvzfxufDHA9e0DuTxp5P+bMbmQMxacb9Zs=;
        b=UBP+VXm5crdhe6IGil8OGArx11v17QUc7VhWuOqhsXg8mZhgGXfG4nWZjLum+SASJe
         MPBm0u3ZFW8oXV+73DAnQn/S9ZX5Tlhc9uBIdLnpZWMGw24CkL6v6+1+sVIzOAOFajkE
         B4nTC966P/WOTIOxeyQMM/GlN1VDdfht9NCgE=
X-Forwarded-Encrypted: i=1; AL+hErHvGpaB0IJNNZCI8cfg+pspOjOBLyQLotvCo+vNrmOcDlaBRWQyR6M/aBzOkI93vMeg7bio5Uus2gStszPHbYYx@lists.infradead.org
X-Received: by 2002:a05:620a:240d:20b0:949:c60b:7b5a with SMTP id af79cd13be357-949c60b8807mr4953602785a.52.1796187634554;
        Tue, 01 Dec 2026 21:00:34 -0800 (PST)
X-Received: by 2002:a05:620a:240d:20b0:949:c60b:7b5a with SMTP id af79cd13be357-949c60b8807mr4953598785a.52.1796187634058;
        Tue, 01 Dec 2026 21:00:34 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb4481c2sm2966632585a.43.2026.12.01.21.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:00:33 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Rosen Penev <rosenp@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 04/22] ARM: dts: BCM5301X: R7000: specify switch
Date: Tue,  1 Dec 2026 21:00:31 -0800
Message-ID: <20261202050031.4062649-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-5-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-5-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210037_068771_03281B33 
X-CRM114-Status: GOOD (  10.67  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Fri, 20 Nov 2026 16:25:44 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add labels to clarify which port is what.
> 
> Also set WAN MAC from nvram, which is offset by 1. Set in dts to avoid
> having to handle this in userspace.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

