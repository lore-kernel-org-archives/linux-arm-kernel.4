Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC22606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qA8i7Y0o;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=PEtRXpjl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BT2gHluFEoN99ZlEROU+hTSpcnmyfsbQu+UZ57OgY78=; b=qA8i7Y0ojFo195
	3sujSfdvI+pXM4Mi3IUDOx0FEl0Ns55YIOJgtLXYq1NsIUMlYFVOy+wUC6azgF9l0kJu6YC6eZngq
	qIa1nhmA4Pc8q5BjbLBF0f5JYUm3M6LIGhkAzapPLRXc68gvLPAdegd9RQVP6lis2MBnN7Onpdwbz
	/2pdpPAxrn49rh+MSzCP2ob5x42+NRbZQ1zDAS8koX/FfnA51hq3o6QUGb3/B7zj0ZktKZWEZd85Q
	gDVtO7PqdLCAEQcBg2nDyvgP8A3+eVJWZWyHPRPdUa1Me572T4xwU62RxbOMu/nvzFACrT0JFo4bd
	DUlKd+rRo65iHpsFFZWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSR-0000000AEQe-35Gb;
	Wed, 02 Dec 2026 05:00:43 +0000
Received: from mail-pg1-x562.google.com ([2607:f8b0:4864:20::562])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSP-0000000AEOh-0qoV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:00:42 +0000
Received: by mail-pg1-x562.google.com with SMTP id 41be03b00d2f7-cde84cb8803so3845983a12.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:00:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187640; x=1796792440;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BT2gHluFEoN99ZlEROU+hTSpcnmyfsbQu+UZ57OgY78=;
        b=Lf9IhNAF0Z2FQSMHsR8yy4RcfV8UsFbHynfkwIuih00KUC1K2fABtGG/hoQtkng1jk
         fGFssdxBJep2jXqnaTXEquwrvJU1XVIdS41vl5QY9TTFBU/U/GNlQYkXiJR1gKDbUrTp
         la7/i0Vj+8pnx4O/PnpKwdamgXrwlrzdoJTH3+3QbsJKJTF/szhM6lOankSDM2hREWgi
         TtLFjr6vsOk/txsj4p7YuVL4qu2j8dQfi1kYm3xj/oij5Td4nVpf8vZUamiAFJc+SKIM
         s7hF9aOqLqTYMGqe5KutCyQmrYpmD2s8nqbZl8FmwPDbzzoOUbUedzuJecmyfmUQlREf
         7Ifg==
X-Forwarded-Encrypted: i=1; AL+hErGcdreSAZFSagXBpGJUXSeMVfh3XnmS7E5qFy7d+7P3BQ+QQZbU4T4F4qS/mz5Ldxp7Mln/G85XbaHUR3RLB92k@lists.infradead.org
X-Gm-Message-State: APuU4Z8xNeUXGKS3+EmGrirY2S+WbKmDQ/RZUjAcMDmqjBf3XVl5NpDL
	NVqnlYtZc3/7L3ifYKxMbB8GCpvPeKjKc48dBneqAqPt00K+gBFBzF69uKe5GK8SfARm1kxbJZY
	idCoAhGONd6O8V+kvzEgUl3V6hHbj5cp1Uf7Oe1Ij68BRalNEQG4b42awQgDivJBIonbYbnzxCY
	M8dmp4e0wVhbzo3cCKrmoUSatdycq4UxBELtyW4DknGF5BPj1xRj3zEkIbyTSvaoxsMYR3td785
	WS6jnBVCzHuRIoPxK3MXCC4xpdoqmEU2g8=
X-Gm-Gg: AZFdTZeMefqfeyYOlogdqwkGO9TUO08DSxOvBZSRyohJpe9wbNh1VGiLHqM/25gBI/0
	Uz+MkabtgU4YDmXhJtEQj6z9Yrpt3t6Ak8TwnHCph3yu9Y5p88AMGP1NhvGFlNcGR5RpJpJwq5v
	YfBwq9/qE06Sblj38gvvw/nYphvLMexH6FOSn4KgIPBHHoJ9hFaZ9zaLAJsglnhihfwhOU6hbUD
	FfiGhdO8d45rtVFaKcAAxLGhU5HXLJJa8wKCPyhUqCVI4J+85I5cKs1TvYIL5s91za6etXoF+DI
	xIdkIGWCVCSJZF+YYfzFAtHDALb0xLqxCeW5HF1dxa6kUKnT9IJU8LJBdzyUsuOU2v2oSTi1nRK
	0a/ryvf65xNj2TFnIWLO18kD1bGZPlna1y/1ZKFKERcnzrngcvd4mMs/5XqmFktJq6RgJYy+Iis
	qyKICtiL3wuCB/893iKY7rbi5pztgnubTCsjSOnzRGfBM=
X-Received: by 2002:a17:90b:3e48:b0:3ac:a521:95e with SMTP id 98e67ed59e1d1-3b41c94ce48mr40975718a91.47.1796187640440;
        Tue, 01 Dec 2026 21:00:40 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ae12863sm25142481a91.6.2026.12.01.21.00.39
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:40 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92125ff2d08so151908556d6.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187638; x=1796792438; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BT2gHluFEoN99ZlEROU+hTSpcnmyfsbQu+UZ57OgY78=;
        b=PEtRXpjlTosv5xpMchMPi3wKPQ3oAzJNtgmIQDuz2Y+JnhNFkbSpwLnAgWBn/amQm7
         RYJlx8Ivrf9tGNl9KZ0KIgebvc55jUyVpwx4maHkjJAXXNC55nCXn2cTyvn65bSw7WDg
         7XeP2L9P8IYlkarXzPe3KtKANdRe4xw+SCx20=
X-Forwarded-Encrypted: i=1; AL+hErEO0anxKFbDNIqR6KJmUHHT9V0LHcRhLMvsr2qq4mpDH5CklO1lH4riNzEMI4G7CEiskwfmfOlglNgrz0WutcA1@lists.infradead.org
X-Received: by 2002:a05:620a:bd3:b0:93c:6417:f9c8 with SMTP id af79cd13be357-949ba9b3e00mr7548317085a.29.1796187638394;
        Tue, 01 Dec 2026 21:00:38 -0800 (PST)
X-Received: by 2002:a05:620a:bd3:b0:93c:6417:f9c8 with SMTP id af79cd13be357-949ba9b3e00mr7548311585a.29.1796187637970;
        Tue, 01 Dec 2026 21:00:37 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a55f9f41csm341909885a.1.2026.12.01.21.00.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:00:37 -0800 (PST)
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
Subject: Re: [PATCH v3 05/22] ARM: dts: BCM5301X: EA6300: set gmac2 MAC address from nvram
Date: Tue,  1 Dec 2026 21:00:35 -0800
Message-ID: <20261202050035.4062731-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-6-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-6-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210041_248283_4EC48314 
X-CRM114-Status: GOOD (  11.05  )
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

On Fri, 20 Nov 2026 16:25:45 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Describe the et0macaddr nvram cell and assign it to gmac2, so the MAC
> address doesn't have to be set from userspace.
> 
> gmac2 connects to switch port 8, the switch's IMP port, which the next
> patch makes the only CPU port.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

