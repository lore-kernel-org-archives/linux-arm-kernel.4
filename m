Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA34606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gr3hGrkQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=dBIYX3d8;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gIva/9eB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=y1j8+RTW/jnnxEuFtySEpAVNBlM9qtolFszsFDM/o1s=; b=gr3hGrkQ6sf3jG
	Y62CZKgwS2hWgYAQS8+T/NENxoCHeUY3ZNd90JRSxswQ3dcNVdEd8zufWhgIs2okMULITkFc0IuvM
	RmiEQ4jnLR557OUfvm9kzPWByvpNl/GiyFbEOMxJmhYPMGVJFiP7kAzNhO7I/chvUN2Xwu21fn3id
	pDLmCvLYDZNQa7jna8rN20ekX986Sp/VD256OT/gzdLKYqEPLho4nCmseCr+lgGMGsKEaRYpxLAT5
	5YoUPSOcQuJwfk4YrZ9EX2eJzZbD9LJt9VSZjDvOiMgfccdYYsYHR2dUMURQipjAsEom27WW6ebw6
	bauxyyd+YJ7KXyDGpY8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcTZ-0000000AFZ0-2d7B;
	Wed, 02 Dec 2026 05:01:53 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcTV-0000000AFUU-43VL
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 05:01:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=y1j8+RTW/jnnxEuFtySEpAVNBlM9qtolFszsFDM/o1s=; b=dBIYX3d8D38bkf3IA2fcAXCnOC
	UoS3hnYLL5LYJ1i6B39mc7Fqc8keBrqk2waAzEN6zqqLnLeaICSPMtElZLHiosR/g+f/J8KxnwLpd
	2SLkaV75PdHXhR4ydJTddKfr+pMyJIf39wmwJGKbAAmsW32wVLl+zoEP7gQ7tRlLj6MGkGtZWgQAe
	GXgu/gFX+Xy8xj6REUCR6YWWzq/2S2vl3vuvisf879SLFGSXIHk00Phw0fnBr1KjuGa0m0n+yUOru
	yON1i9dZovUPu0epC91wuYT+o2910WEaiqe6ya68m7bQJTccng0CHqy0jVOcPOVr0hxvyd4GsNwCp
	o1aaos2Q==;
Received: from mail-dy1-x1362.google.com ([2607:f8b0:4864:20::1362])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcTO-0000000BoUk-1bAB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:01:47 +0000
Received: by mail-dy1-x1362.google.com with SMTP id 5a478bee46e88-385c497bf94so994349eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187700; x=1796792500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1j8+RTW/jnnxEuFtySEpAVNBlM9qtolFszsFDM/o1s=;
        b=FgnGYyRrNMKCzcrixVjMr5ZBcNx0WJwTHNwv1aTaVcsSHLby5u0D1koQvj/GQmxHbh
         m1Wjng5tDe6pyF8B1Tct91sfn+HzL2QxhYISVfHVeFo+7DXu9IkEhqllGpmsmCGt5sUJ
         84sxKMc8WJNkMVh+INz+/3Rd03nSRofkrBrdI7LfgE1kk6LfMmqlAPmDoBWBKUXavIhr
         O14n1Gb83Mfxl/3dYaoMycSHYOMOJJX/Q12NgPYrGDTuID3WchKtmpu3nASAIhNMzCtx
         GEvztMDSfyU6ykF31b4oi+FasAN+8Njh+A16yOgSlGoeWferzM37Cc6e8DwZS0t6eheN
         MP6w==
X-Forwarded-Encrypted: i=1; AL+hErHVrdqc2YaLgA979ZTD1oNt2UVGOl7185O9XZ9u6RjWiTXPahgperXxVDy0oqUh0dsjTN7CC0ui73J1cWjjsktN@lists.infradead.org
X-Gm-Message-State: APuU4Z//4jpBZN8Q9snWfNi9s/SOuGoreWSRSB4CnUI438OKc95FMlBa
	oVbTQEha6fyZ8VP5E+mh6isi5hAWLExvQyH7E40fdd8oynxKE77V/aBJ3UzRT3gC+im6W/y9Z62
	dhpOt/FXCjVcmDBlfsK6iHV/KaFTZX5v8kwgddrnW4F7w0XVW1h1Bsbjcr75qkmUPkqDSDy9coE
	AFQ8sfR+URdBI0j/o3UzPx3Ep+9/XEVwfl8ZlaS2pVweTP1lLpS+MnDh3bRMz6hieqXASZT5lYa
	HV5eG+EMBR3w2j0ObAcItyCRmJpbDeoOwg=
X-Gm-Gg: AZFdTZcl5mUw9ptWDngZLcMPAjejPh+kXbvViyZ5RDuqJtWDI9wpzA+hLQpqemjT1XJ
	fDV02fbcCoIFCGqCiCLncFZp/cempxoTP/RndOms5/S2pK1aQSHskIh0AT2rsrlV3E/bGNe98lm
	nB/PPw6ov/SoZTfvPsInLBIczvvd4DE39xznOCN8xFSDDymbMsD90Yej4qhwHMKG2GZXCGSPEnp
	UOyDmLp7XWmAIwIpPw6OLcjImvVi+bl/+52sxGRcICNiJatciiBQIsgOPS53WQRo2LCVAgfTzIt
	a9VxV+6yfXSYDFyOhXTNsdM+ezmg9eZQt0UIw6TfY3CoLRhw3FTp9EQe8yYGv/9J4wwfxECTtMe
	T4JIm5gCJs+r62G/ObwnIrqMZ0XCRaBxIG7sY6YiTpbVGscKumJd9mfxD+183pWbRwWAGfIOkmS
	7Ari8o9+ncGAQxCMedkUWeSy42+qwebB7NY7+obq8C
X-Received: by 2002:a05:7301:4d0c:b0:376:a6d7:8f6f with SMTP id 5a478bee46e88-3856ec3ec8bmr41088627eec.17.1796187700162;
        Tue, 01 Dec 2026 21:01:40 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385674d483asm6607257eec.17.2026.12.01.21.01.39
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:40 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92134f1eb00so168400996d6.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187699; x=1796792499; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y1j8+RTW/jnnxEuFtySEpAVNBlM9qtolFszsFDM/o1s=;
        b=gIva/9eBPtZjxsMYLh6Qn8M789HLvNgo8CsbfY+eFV1X/O3CUw6YklgF5KoRTHoRLm
         cH2ZGfUAkDruf+7+G8r0v93U9pN2EBBm3d0e/GTsfrh6jrQr2c7/VnskYVzo3hF1xIVD
         AIz9KPFy/XQg+YNfPaPWBIumXi+TUqRvo5d00=
X-Forwarded-Encrypted: i=1; AL+hErHMB3TBxYqciPcci27EDnv/Rl/RKS1UpsIXRq4cJgSygO0JcUW1Um5JwY5WRsWYuMEt3Ii7sudUVn1fUx6X4hYX@lists.infradead.org
X-Received: by 2002:a05:620a:628b:b0:948:e2fb:8ffd with SMTP id af79cd13be357-949bac7fb13mr6480879585a.75.1796187698631;
        Tue, 01 Dec 2026 21:01:38 -0800 (PST)
X-Received: by 2002:a05:620a:628b:b0:948:e2fb:8ffd with SMTP id af79cd13be357-949bac7fb13mr6480874685a.75.1796187698039;
        Tue, 01 Dec 2026 21:01:38 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34a8d3sm3010442585a.10.2026.12.01.21.01.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:01:37 -0800 (PST)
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
Subject: Re: [PATCH v3 21/22] ARM: dts: BCM5301X: use gmac2 as the CPU port
Date: Tue,  1 Dec 2026 21:01:35 -0800
Message-ID: <20261202050135.4064201-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-22-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-22-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_050143_873095_610E0E87 
X-CRM114-Status: GOOD (  18.02  )
X-Spam-Score: -0.2 (/)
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

On Fri, 20 Nov 2026 16:26:01 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Port 8 is the switch's IMP port and connects to gmac2, which is present
> on all Northstar SoCs. Several boards with a single CPU port use port 5
> (gmac0) or port 7 (gmac1) instead. Switch them to port 8 and assign the
> nvram MAC address to gmac2:
> 
> - AC87U: the MAC address is assigned to gmac0, but port 5 is disabled
>   and port 7 (gmac1) is the CPU port, so the interface that carries the
>   traffic never gets it.
> - SR400AC, Luxul, R6250 and Meraki MR26/MR32: port 5 is the CPU port.
>   R6250 had no nvram node, so add one. gmac0 got et0macaddr through the
>   SPROM fallback, which gmac2 (et2macaddr) would not.
> 
> The Meraki port 5 fixed-link only repeated the bcm-ns.dtsi default, and
> bcm-ns.dtsi already describes the port 8 fixed-link and links port 8 to
> gmac2, so drop it.
> 
> Boards that use several CPU ports, and boards whose MAC address is only
> known from the SPROM fallback (Buffalo WZR-600DHP2/WZR-1166DHP/
> WZR-1166DHP2, BCM953012ER), are left unchanged.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

