Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1150606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 20:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wxUzQexC;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CZE0Zhky
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LDiYiA1/TtIfUu6rk7IVRzDznJaT5irbPl6acpnQbY0=; b=wxUzQexCT3N8t0
	ZwO1lsHPU+N93UOb17f5UfKz94GegQr0ksPxWXNDP/4C8xJ+eKvdjHUfAQ2YmkmPRIESO2gNtG45v
	YGZcG6Xlz1/F60FTUaHUncbBWoE1drFarKWqSXNosXGI6Em1eYcHYVf6pPqvMKX0uR/gjfoE6Wn6A
	uwqOLSdE6WJUnKzRCscOXAn2lSIz68X5xHpFEa2LIml044NrvL0JJGpQvyFeTwSGzsh7HrSBYjQeR
	RiOEWXDms5PrS75D+dviNNEaWXsW5AhvBuviYF80vxS0gUEKmg5Is82pvk3oP0FZ9og4aubX9O2wI
	DxdnMw3VMY+o0ruUQAEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbODs-0000000DEhh-2rzg;
	Wed, 09 Dec 2026 20:25:08 +0000
Received: from mail-pg1-x563.google.com ([2607:f8b0:4864:20::563])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbODp-0000000DEgU-03Ww
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 20:25:06 +0000
Received: by mail-pg1-x563.google.com with SMTP id 41be03b00d2f7-ce12ecc2af9so126192a12.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 12:25:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847903; x=1797452703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LDiYiA1/TtIfUu6rk7IVRzDznJaT5irbPl6acpnQbY0=;
        b=EQfk/yiveEBbOm/tEyDNwLRIaEH7jlOaCqcOlKr+kyv87na+fv40YIDkJmyJuGbHCr
         rO3Zfi5OpTcyrNIH1gpX8J6AqKYsFk7thcM3/pw+ll1Atwsi+jcWyWubCgUsQ/Kcc8vv
         uFkJOhNgVp2aoHMxGvrwzeNplLMnIosLIgAbAanqoMg1B8CSWyhWVc2wCxRj/kgAvADy
         9USWAypvH74Yinm8ic7x7mxwOGjT5UMj0EtlhIQLg4rb3l9psR7IuKmTPt4LA3/5J0eU
         NA1tLQ6eoMeak6ul4y+BEa3aTT+XqhLOsNqS/0edTi1s1OzglN8A3qCdr1vpPlLB9Pax
         qhog==
X-Forwarded-Encrypted: i=1; AL+hErF8olS8VC4pg+48fGVZQ4VvRy6oZJDrMJBzw9H+Qnf6scHBrbAkSRg9tQj9jtROetJh/67cqf2fF1Df8TucDHYC@lists.infradead.org
X-Gm-Message-State: AB4q+uGkLyPPQEJMxXhMpWHW25HECbOgFdlKCMYMY9LBOcTZB6uhURld
	seWIzkqTTr/fhbT3YF53aRGTukYziieeJClTTqDhi0HkzVLl8cvOrWu4UjZi9HUbtQNHQamXMep
	7bH4yhprCwQ/9FgRKZzCIt1g1PyAO+Upa0k0duVYcM6nI6xxGdhay4p8GE34G0DJupB2DzOaARs
	hT/QhaYtSMcFnJRN5hBR/+2wod1ve8am1iluTBeVcajwPe+H8JfOOiVsn16vcYH4YBX1d+hz3B5
	haMO9zBQusxytPBYJ0lpGHGc3iILGECb+w=
X-Gm-Gg: AZFdTZf273SYnwi4fdwquOJ9pOjXCKJgh39a/hJGSIvQvp2wwUYNkly86xSeNbuCOd5
	UQS1AE7/YHODE3zmNjHY7ioUd51vTv5XnqM6+K0ll/pN9nWCd/37XrBa+airaCgCD6Cdo1A3+Cc
	9LtOQz+xBHVbb1sY/46CdvOPY0wkoUdSh2eFUbPqVahsYzFiKz+zai8Y8so7lww4a0DQX6xtx5m
	vTfAIGXYILro4zI5utTHc2xzA3DYt6N7BGKTq7Bhnej1m1ltpVkgT8vHyoVB1ElpvT4WCrBQ+up
	s4FNb0c6jsLj72aq8q028WTeJKWKBd4ua03EYgCBrMlnf3pNgnWzi4WlLwHomRLiqWS1Z8v32DH
	1kIKNdXvpv+VYigSjEN3Gp1+hILTWEq8NEqREl/asYMdAszyVNdPECKyvYWtpWedYEPP2m41Qfk
	95eWqUOcjCKamqhU7HvKMlq1af+hpOpHTpZGQyKCes5iQ=
X-Received: by 2002:a17:90b:3943:b0:3b5:32db:11f with SMTP id 98e67ed59e1d1-3b89cf87d1bmr350408a91.18.1796847902980;
        Wed, 09 Dec 2026 12:25:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89f5f49edsm41249a91.0.2026.12.09.12.25.02
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 09 Dec 2026 12:25:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2c860dbd2so122823b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 12:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796847901; x=1797452701; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LDiYiA1/TtIfUu6rk7IVRzDznJaT5irbPl6acpnQbY0=;
        b=CZE0ZhkyMashkAXWJxq8w1tV7P3qZScxBw3qkoRz8VNduIrp8TYYVnzA5gB2tN6zA2
         5A8HF5Dl55uCvWQD5Qe1m5tr/WlumjbRvE6Vll18cfVBgoigmnUlM/B6OCT4QYD7Ekmq
         gnJMSu/sqtNlPAu16JCwdLnPZmVNmYHSBGBdY=
X-Forwarded-Encrypted: i=1; AL+hErFTU8+8c1Zt/TqVUAq/0/C/Dgx6hd4rK6UREgSo/b/TaPAQx9f9GVxoYfBuSgM+BXBZfAtuxYCWQwFnCDCjzg4P@lists.infradead.org
X-Received: by 2002:a17:90a:6d90:b0:3b1:6689:a016 with SMTP id 98e67ed59e1d1-3b89cf62a3cmr222220a91.16.1796847900960;
        Wed, 09 Dec 2026 12:25:00 -0800 (PST)
X-Received: by 2002:a17:90a:6d90:b0:3b1:6689:a016 with SMTP id 98e67ed59e1d1-3b89cf62a3cmr222208a91.16.1796847900453;
        Wed, 09 Dec 2026 12:25:00 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f7459f7sm131429a91.1.2026.12.09.12.24.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:24:59 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v1 2/3] ARM: dts: BCM5301X: Archer C9 v1: enable gmac2 alongside gmac0
Date: Wed,  9 Dec 2026 12:24:58 -0800
Message-ID: <20261209202458.1100818-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207210426.70691-3-rosenp@gmail.com>
References: <20261207210426.70691-1-rosenp@gmail.com> <20261207210426.70691-3-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_122505_113588_97A76931 
X-CRM114-Status: GOOD (  12.47  )
X-Spam-Score: -2.9 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Mon,  7 Dec 2026 13:04:11 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Port 8 is the switch's IMP port and connects to gmac2, which is present
> on all Northstar SoCs. Port 8 supports all switch features, including
> those that rely on trapping frames to the CPU, so enable gmac2 and its
> CPU port in addition to the existing port 5/gmac0 link. Port 5 stays
> available for traffic that cannot be offloaded.
> 
> Requires the addition of an nvram node to specify the correct MAC
> address for GMAC2.
> 
> Also specify the WAN MAC to avoid having to do so in userspace.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

