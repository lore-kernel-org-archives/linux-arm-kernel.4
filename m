Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE647606A685
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eENp05gY;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FdXFGluu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=K9KerkZD6nEGqpXKM3DZO7H68+unSKF+AN5LnnO+c0c=; b=eENp05gYqEitQN
	WXmdsv48/fE0qVwJxh2anx1RLPcd1UDop5+UvxiIuHhAQ0sfBSJZFgV3P9wPSHtMlz35uGBFWU+2x
	5ENMfnOqOra1LegRZ74Xsvejz6WCXm3wN25ToorlyvA1/hDUa39qMplo+JTHzdf4BHWc3p8f/uJ1H
	gNBCVrT16RT9Vn3vNe6xPB7IoPr7m2OwcKsoXjDyptG/oSUiZYAEZV2iiNL1ffXxuwBBlLLxN10ct
	Q1sgB8XAeBsRNn7/ma8qjaOglYq60cFpnU99hgsSXQxH4kmTlta32AaBDYFo7oRc0uFa+U3TCsKzW
	O5B4YRTaSHAncINfoXLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSV-0000000AEU8-41wp;
	Wed, 02 Dec 2026 05:00:47 +0000
Received: from mail-pl1-x662.google.com ([2607:f8b0:4864:20::662])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcST-0000000AERi-2faz
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:00:47 +0000
Received: by mail-pl1-x662.google.com with SMTP id d9443c01a7336-2f07a960666so97476305ad.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:00:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187645; x=1796792445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K9KerkZD6nEGqpXKM3DZO7H68+unSKF+AN5LnnO+c0c=;
        b=ABaLmd0btt3zr6JJo8d4EXcsbMbBsvoX/PE3uEZLqo+hLhbzXknKvPMoguE61u4dka
         BjbaXpIkLoh6tQipL9flwbZaBZdXg1g1uag8DzP3Fa9zYaoMjEt437dxSBTQmYI1wog9
         qYeadg6Qn2Ba7wJSeZgr9mYPc02YNJqEtRiloOQYc4hF/ZjnZp2XOLNvnpDg7ryAmVsF
         s0s4piBZPyNFpCi6DguEzj2LHg10eIldv+pv7nZ9nBYKgQUjCw31/BL9PqKHkda+kW+f
         lIfBSxZVIONqFF97PljVNnBv2w7mVfjW1INk2Id7rH+3GF3T7Hjgl3Tq0cEQVAfxBJzH
         Wp+w==
X-Forwarded-Encrypted: i=1; AL+hErH3PvbXOPxhyOlT94nNIdZhVaICYx0Zfh5BhCy+dtYzafdngHII6VEjTLuLYG6MgsB1/GWlPJ8hpK5NA4x9i1rh@lists.infradead.org
X-Gm-Message-State: APuU4Z+PNDUZf7gwnYGeDcKs8Uh4ZM8CZ55z/xzMSqhaIYuDp8oXxTyl
	EuDMHYVszqgwGBZA+IJJUEhr12AvLfrxdQiDiwvi2m0g9nkVIDCoQ1wMfjA3gFI9qttnwmlfBec
	aMNMimFGYOQksaQApqeY0Eif9wOLd4lNjLR0v2bQLxWmpVSORytNFYz6Xs1aNNL4Rt/ZKE9Nkyh
	1FTazPTe+gk6OH4Fn/o42SKDp5nJdGv0CXjafjC4DuEfHNBB/k9jj/xQFUm5X7QN2Pdy7M87Bjc
	82B3Xnm5zB+sGPNVMoM1D+dHAsSPX9EgdQ=
X-Gm-Gg: AZFdTZefJiGh3Xyx/jZpk5Ms48P9oBBrzNVtcM2wLjSwISXRu/PPFRoEyXt/yADMvy9
	k/q1YOEUflIFb3YeVValfeT0kQqn/F/IqAvJpBzmamIbWUSDhYYERdEEhqtRb97JXOLQcA+hcWr
	ca+vwrpmv9/yK7mOp6eyWv8zTUDM+7iGJzdCxdnT+qRQomsdjOv4Df5ToC/Zt0f/7AZDBvplFIy
	3/DmiOHS/F4laxiAquu2JuUu6MPQ5olSw2nFblE3XU+6EOQ4TgFbj/QhC6fS73qAgjPerLF7tLG
	3DekIJztPWB2Vj0bFQk1L/AGacF0o2+Sk3GYEHDZLcjV671EO/uLHQguRKzGbpVH4XInogQSaBT
	eSrotxiVmNO0k//MPSz51k24PxHoFRt+lbRcRDZgyFhWuRzublgzfp2+JoduRgx2yq+Gk5zpaKq
	eZx/L3UB2I/jVeah3UqAIfPyb5B/cpq2esEr4lmosvK9c=
X-Received: by 2002:a17:90b:3912:b0:3b3:b632:7f1b with SMTP id 98e67ed59e1d1-3b41c9b2be0mr42794063a91.12.1796187644581;
        Tue, 01 Dec 2026 21:00:44 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ae12863sm25142588a91.6.2026.12.01.21.00.43
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:44 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495dd0f07eso2166236885a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:00:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187642; x=1796792442; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K9KerkZD6nEGqpXKM3DZO7H68+unSKF+AN5LnnO+c0c=;
        b=FdXFGluu+n4i6XOKI+I0CzbuZrFNjOK/VsHsccT+Vz4rvwvrK5U0ZNAu/ZSQeXNLS3
         U0hVNZpmdi350Rf4dulC8/7nwwDVttrFI2gI9ZG7Cr64a8ndDlGDclVIUZsoflTZVLw1
         PE9vjaM9/zMrkNtWhk9MCOHfL10phmY1w0F1k=
X-Forwarded-Encrypted: i=1; AL+hErExr3uE3d3jNonQCnfo9esXzBPGdKOEqwt9/+O8qcWOhpzni9WewyOwqIIa5zZEopAdaBihBEYidEkiG8wnsKJg@lists.infradead.org
X-Received: by 2002:a05:620a:1711:b0:949:7759:7fb4 with SMTP id af79cd13be357-949ba9e258bmr7146502585a.39.1796187642477;
        Tue, 01 Dec 2026 21:00:42 -0800 (PST)
X-Received: by 2002:a05:620a:1711:b0:949:7759:7fb4 with SMTP id af79cd13be357-949ba9e258bmr7146496785a.39.1796187641822;
        Tue, 01 Dec 2026 21:00:41 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3a646fsm3022620785a.22.2026.12.01.21.00.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:00:41 -0800 (PST)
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
Subject: Re: [PATCH v3 06/22] ARM: dts: BCM5301X: EA6300: specify switch
Date: Tue,  1 Dec 2026 21:00:39 -0800
Message-ID: <20261202050039.4062812-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-7-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-7-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210045_677991_D0310E01 
X-CRM114-Status: GOOD (  10.35  )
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

On Fri, 20 Nov 2026 16:25:46 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> bcm-ns.dtsi specifies a default layout that is not correct for the
> EA6300. Also allows setting the WAN MAC address properly.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

