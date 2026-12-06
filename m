Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29B9606A6B8
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 16:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aqcxq09y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aXFAOnO0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kvSkOUSRFrGWbeFSDZWIsoDiPyDzoSDBkze2rRTo7PM=; b=aqcxq09y8YUFQC
	gMsl6VPHjVPAO+DfeQ5cQy4u4o2ulm/rwZ99HMhSbz5Zbbk5zEnhibclnNudOZ8xz4JKEt3GuEBaj
	O4DCjrbHJRYj57G2OF64a6rSqZV3N1qVj1uJrsUVAjzUC4YQytNAr7t5UGWJsEyCx2dOurC4jD7CC
	VXZActAFfiVFI8N3mcswKZeax4XNAfr4u6xtvRqK4XAg0wZhE+r4qKm+ad13mA9uZ+d5cacCr+hpb
	sm37q2fnZa4wV8Vi1TZDUqMoHwCmdIAn+FUn02toP+d7vjAqb3JRn+9CIrdYQEfVl91jCGKDs1mA8
	hRKZshaW30tD142KiGlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFYa-00000003oz5-2Wv2;
	Sun, 06 Dec 2026 16:57:48 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFYX-00000003oxI-41hi
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 16:57:47 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso24452475e9.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 08:57:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576264; x=1797181064; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kvSkOUSRFrGWbeFSDZWIsoDiPyDzoSDBkze2rRTo7PM=;
        b=aXFAOnO0K3NdYCCA51C54XtcIaUfgwCTMjjndhekwJ2sMJFhc9LY0iHfgVbIoqgGoc
         ho0JqUlYv3629/2FHF+6uPjpGSPilCq3reC9xT4GV5G3iwjyYDAp0QcE3RNmJ/NzOrhX
         BRvp++Jn81A+0fIoQsGGsZZFknYi9kI38zyt6D3ATPBkm5hPV34+4joSbeUQIj0pwluu
         qgEcvoUP7sFLfjBNKuntlPZaXLiSTdrs5PAOZC30JHQX0Rv28E6E0G7WBYyGs9LrLFjD
         SWf6FDGpHSqEgFqUyGHXFCRKRq7gqPECnPkNjnPowP828Gm2Wn/GSYMQaMqjaPz8wjZs
         b8yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576264; x=1797181064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kvSkOUSRFrGWbeFSDZWIsoDiPyDzoSDBkze2rRTo7PM=;
        b=DSG56bfZOFGDc1kVOlsPy7jedHBh9tz9+BMV5LOnBmAQIstmA21Xp2QySsnUmotvYc
         fuocP91+3mXVTkJ2aVEDaF7PzxBvaKdF+/l5INm+tluDs3GPhyPA/QK96aN7GfZrV6gv
         8jPquHOTu+misn9OJ7H9whyffkSEZSRWZUGdUo+nv3YmX5SLxiQmYMJQOiYYkWviu4U6
         gpk/zgbjI4oj6jEDdof8sXf0GE3FNITmdgZna7i/VgvZatiQZDQ3QW0YpRXp5zdluj9N
         cF6rJHnfK7DJS0ou4hNtydIlL9DXA7zMW2fOSK693La2vs2fRR3YjLJcVcOiME2SCRHY
         HhyQ==
X-Gm-Message-State: APuU4Z+1uW1wOB59XgLJRqUPJ1+Pv5NxrQKidUweN1BCE0sYrRk7/qsB
	fq41tfVAtyTCU80LhPc5kQfxIJFPK5n3YPNQPSMpoH6+lCh1zZsuRl67
X-Gm-Gg: AZFdTZdzN1xtorPhhj0DCRdo5XgG90hD/uIBETfSjQz6NbM6P68F2XyaXQ5hjmZV0Bn
	kzlKqT/4CzRAbLY0PBPXkUfCfkDikNqjGpGwTVhb4QFxINc8WdWI57TRCYWmGxMbwJE1j6sg7jw
	ooe9Yz565SBx7obOBQOKrow4dSiYncVEJs8zOonIyart3nxsufdp7MLHD/LRX1awLIvnS3henqa
	RGWJgxTvlkiOUfyP48HmYd9JAJCah1jehrJdt4kkPIQ7c9rQ4PNtZQmCeEGYNmwgGFLRY4wGTqf
	iYhBZouXNRTLiM/fi4vLMjRSStR0pubouu0WmtSxMzeca1Xg1EtTGMyOKzHT8rtdQv/2md8ss7K
	9vj+bbOkiw/8g9iXbHWF7/tMUXXQ5AB52ZYm/xKobYGiUnW72geijwI9uUpdku1kokeNqU8Xa8H
	SInZ5mwQFlJIoLiEujCXvRAoKcEPPu1UTvqQdRz4Po60SxKc/k8uk/zdUF4Qyf4ZLICoISzwXj4
	cGYa/eSwWcR8wTkbqqd8Eqgb4M6dWLJk3RDLy751d8m9sI6NwyChq0/jBSP4Ug4abrjfwZ37Y8U
	d76rUpIa1gwu0Nt6JsiazKoNJJnmi7lyl/DXgRn9nNfJTbtf
X-Received: by 2002:a05:600c:8b33:b0:49f:e8bf:8f9b with SMTP id 5b1f17b1804b1-4bbeb6ec9c5mr154081315e9.4.1796576263982;
        Sun, 06 Dec 2026 08:57:43 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm302538485e9.1.2026.12.06.08.57.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-arm-kernel@lists.infradead.org,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 6/6] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Sun,  6 Dec 2026 17:57:38 +0100
Message-ID: <20261206165741.71133-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <aadc4ebe-04e3-40d5-89c1-7ff9a948c036@broadcom.com>
References: <20261204151052.393800-1-wafgo01@gmail.com> <20261204151052.393800-7-wafgo01@gmail.com> <aadc4ebe-04e3-40d5-89c1-7ff9a948c036@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_085746_019322_D5C99FD1 
X-CRM114-Status: GOOD (  13.83  )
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
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Florian,

On 12/4/26 10:01, Florian Fainelli wrote:
> > +	local-mac-address = [7c 10 c9 e2 3a b0];
>
> You will need to figure out a scheme to assign the proper MAC address.
> Can you use a NVMEM provider like what BCM5301X does?

Yes. The MAC is in the CFE NVRAM in the cferom partition, same struct
as on BCM4908. So I can do it like bcm4908-asus-gt-ac5300.dts with a
fixed-layout cell, I will check the offset on the board. The
local-mac-address is already removed in v2.

> At some point we will want a dynamically parsed partition list, does
> bcm63xx_part not work here?

As far as I see bcm63xx_part only handles the CFE imagetag on NOR. This
board has NAND with the same layout as BCM4908 (cferom and two pureubi
firmware partitions), so I think brcm,bcm4908-partitions with
brcm,bcm4908-firmware fits better. It finds the active image from
brcm_blparms, I need to check if CFE gives this on BCM47622 too. For
now I boot only from RAM, so I will try this in the next version.

Thanks,
Wadim

