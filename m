Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595E5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:02:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WX5ig3qi;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Z4hJgCDO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OMG5BVQblyv/4kBrM5IrheLJGZ46mK5jEKeYQrHJtoM=; b=WX5ig3qiQp1q7x
	mk9hIRbw6qA5mvCfKFzb9QwAJtIArcuGMXrzyKU3UzENclYsys/KXrF9vPQZ8FpA60XJgxTj1SkW+
	agFNVJoIxiz2kZV6w5lTH0rtLZk6aP+c9xUgLi4maHgIOHJoBXFt+PU1nk52UIPYwT5XEbYWTMYRE
	OFgBapPewY7p/RT/dRYhFGtu21MtHi1NxTSuXrFwPuegwSuxDrPt8H6n/EFbs1iW9c1sAc0U/Su7r
	JIEgE3BiVbYB6MveYDVNH/vY4kWiBvzuf8dnh2uWjxCF6XkYgpZn1OCxlvMGKK1Y3DZY4Zo3qiZhe
	KvmlFR545wVm5tjMNDkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcT0-0000000AF1i-4BXe;
	Wed, 02 Dec 2026 05:01:19 +0000
Received: from mail-pl1-x664.google.com ([2607:f8b0:4864:20::664])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSw-0000000AEvJ-2Msw
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:01:17 +0000
Received: by mail-pl1-x664.google.com with SMTP id d9443c01a7336-2f05bc71e01so53833305ad.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187673; x=1796792473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OMG5BVQblyv/4kBrM5IrheLJGZ46mK5jEKeYQrHJtoM=;
        b=Vlk/+9/jffGmZe0Kb//wjcftp7cdJw4j35nGCMvHgFCQBDGCk01KvDZORl3c/4tvdH
         UZS+A1G9vZCgGceKCv/SZ2XLOiVVHuEEfoeB7Su28X2P4sCEIbvf+jEIejZhKs+UUBLu
         Ko/xDJnTk1qcmN3wB0E/BS/joQ78aeGT+zGqPndTIdeRc8vkv+ub2O3o6Bq1qWH7Bwgo
         dgoPi8PwISSceN59NRlMlIjzA1pzuCMhRryYtUqFMabTy8a1sDeHTz3LxjGGsrxINk0t
         e6cUVW7VIIIievGKsKWd438j4tE9K61a+Wupf5UdU58J86KDfq20RDLZyA5lpceUB9uE
         Tlrw==
X-Forwarded-Encrypted: i=1; AL+hErHr6CvJPRJNodC/Ez3tROee5ps6HIuCloY6x3cgyE+AWzk2I4ru1U8IVWN7sppvRFX7RuX1Hmeiuyq0LCPiwPTS@lists.infradead.org
X-Gm-Message-State: APuU4Z9jWqrKPeqaoAsw1Tk1t1Wh0a1ncgIUJK5XiFiyW2LUDcL8KFzH
	WezS3G9DAANVZ8lX5yD27Yf1C9OVDNvVc24bTWhSJeH1oiHV5c7SK3zt6khKuKQB4RJDCjcCchT
	2MdklyOOqQJo7/gQcRN6qDSRPeQ2Kf8z4Kj91gHpyc9HaV5CSTIeZN2R7bHxEms+e5rY5xSkxwe
	t9EA6H49eEV/dt4rD4pte7NqpelSj5dfVwbGR4w1B04xrxiWeIGCK/WyygDF+RF/xRmmuLs4p/J
	2DWXTbweVGmJ/1CJFVeO+Tv5NV2/2sOzs4=
X-Gm-Gg: AZFdTZfFGMA2JZu5GE8Mjt6ACCulcYOVnO0y8T1J4xHjb7BcxGJhWIcFmKWfGZ2uWmt
	DT8zOCwJVu10/of/U4ATmpZDBYjpG3LNUu+vDMXi9RYWSXD2LsA5uW6LIJs4H9K78oIIy3Mjjt3
	PvjtRpTM+pAnZgwxaFVnzDVAVjPObXOdi/GlN/C1vVLdKtxztntWLrVSoxHE6ClpKvkcKN+tfuU
	zc5J0BiGYTBICqSblA40iOzS0xi21lTSdDlycHIW+z+D3HgSvHUjNAMLuiW61pLd5viepWOlY8m
	43zUq0siObCYtgDs99ITNZnYAkAD3d3CdoddpOZVONeDq5IScpgx9S5pjsqAjudTiDxX03RaBDS
	ARQaUe7smOOwEuVEu9BlG7KNLwMmecaMGmP6TcFxCmtEXGV7WArZDpebObyzrrYZqHh9f2gfk8O
	fnGl9nEMqGEW1/SigjdMDv593pMM4+SPHTNel1adXrBD4=
X-Received: by 2002:a17:90b:6c6:b0:3b5:32db:12a with SMTP id 98e67ed59e1d1-3b532db0513mr18553284a91.19.1796187673379;
        Tue, 01 Dec 2026 21:01:13 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b4062eb7cdsm25236357a91.8.2026.12.01.21.01.12
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:13 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92101559a2bso201968946d6.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187672; x=1796792472; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OMG5BVQblyv/4kBrM5IrheLJGZ46mK5jEKeYQrHJtoM=;
        b=Z4hJgCDOtn/PFZ+MFMufPinjETMHiZYd8yM/0dRCfJj+AEhHAuoTaAYba903QkL2xf
         OSBkJ4daaAnTcyqz6a6RQRYqlw45itvlsFQ7gXY8ybP5bss/9fuwJUjMyVQXny7ziQMH
         Nx8BaWM5/0D+wyj3J4rhnRDVYOqat3s/K2GGU=
X-Forwarded-Encrypted: i=1; AL+hErFptPoDfQVtyyggaVMFjW/alS1mY48gBvTw5bc36VhysvOnZKZ4pHO+S5/p+Q3OLM3/HdzXdnngB2G4IAmyQZ/R@lists.infradead.org
X-Received: by 2002:a05:6214:1311:b0:921:1d6d:6674 with SMTP id 6a1803df08f44-9213497c169mr780802646d6.2.1796187672072;
        Tue, 01 Dec 2026 21:01:12 -0800 (PST)
X-Received: by 2002:a05:6214:1311:b0:921:1d6d:6674 with SMTP id 6a1803df08f44-9213497c169mr780802446d6.2.1796187671674;
        Tue, 01 Dec 2026 21:01:11 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9213515f467sm339788026d6.41.2026.12.01.21.01.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:01:11 -0800 (PST)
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
Subject: Re: [PATCH v3 14/22] ARM: dts: BCM5301X: R8500: specify switch
Date: Tue,  1 Dec 2026 21:01:09 -0800
Message-ID: <20261202050109.4063491-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-15-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-15-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210114_619588_9805D3B2 
X-CRM114-Status: GOOD (  10.31  )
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

On Fri, 20 Nov 2026 16:25:54 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add labels to clarify which port is what.
> 
> Also set the WAN MAC address from nvram, which is offset by 1.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

