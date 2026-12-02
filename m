Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A421B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2ZGRd4VY;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WNCNHF3c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B97TEWyZiRFyoF6KiqD/CDPcd0Sem3+CkoiRLLp0T6M=; b=2ZGRd4VYzB176i
	EJcgy8/5zvQ3taLFYesS1FDef3p4DTFIR2mQUkoKLa7YfMtu4jFuSwSe89P+Zvk3C+3kA3UVKUuOf
	2dpPbjcrrhGXwYZ1G9LtfpTEne8UVfepgW33FjbI7/NXgTEUFnBX6rz5SMM7VOLXaD7fbMfT74dzC
	4VIx5+G8zCO4uDzYclZ9Os9URb4/ueGao9oocezQgwPae3gLChramVgRARBLKjt7D9WSPcuO06Z7U
	oJL21Ay1C0939/z91klq0u2HZHQIV/iWat6f2Lu3TPE5YQRak/ySB1iSX64djVekhDaLUEOuadQ5f
	uHIRfTm7wdTVOg+oXC2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcT9-0000000AFDa-3JuW;
	Wed, 02 Dec 2026 05:01:28 +0000
Received: from mail-ua1-x964.google.com ([2607:f8b0:4864:20::964])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcT4-0000000AF5P-1g09
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:01:24 +0000
Received: by mail-ua1-x964.google.com with SMTP id a1e0cc1a2514c-980c4258105so7184199241.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187681; x=1796792481;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B97TEWyZiRFyoF6KiqD/CDPcd0Sem3+CkoiRLLp0T6M=;
        b=Ur5/F1lBI+q2wjV3JfQasoeWL7XQV0iNE3NG9uGeUYk5O7kzU5yQel2cHIa7vkuD34
         8IDEXpXRb0o/0QTUUksGR1hSeSCsgNLkNhyOkYe1dD9lCj7dmZGTwbCBfWkjmdiHS+dr
         N+EmjubW/L4+pZ8vwsDHXgr1wWgUwv/Ou8AWk0bR1QGH8P9yrZxcoyIEVwf/nNMgyqjP
         GOcSdpSD32ul76GxLs2A/grCVNHQXi+NfFcMGaK+4wb5fQnm+p6Dw+hTDulj3WmoQAkz
         MClFXNR8C82nFq+YxtrB1tuFBBmwebnatsW4F3QRL3BpROsq+RFZft0A3r/JzT51Vg+K
         2KHw==
X-Forwarded-Encrypted: i=1; AL+hErFqxbBt09O/guSXegkLGbbM+z+efXhWdmA28YITf1yhouVDkDzQq8B9NzeOTQdXuMWOM44M9e0hMXlbbNHxlgNU@lists.infradead.org
X-Gm-Message-State: APuU4Z8fHIj1MlHlzcUxRkYTu9x8ykqvGOIUd9sCcC7QErPNE7k5+U+C
	oVAWo0cJcw27kiegLvzGc7lsC6ec5MFyazHADqnSycvrocYWQFb5YPcoHr60iAvcYHgfqsHkKci
	bIQnJf+xYfFk7RYDIuqIM1IYdNFmcgmRDorMEOIUwyI4jiIs8H347WbiTdAHVLkHkljwCNHCi7i
	5H9iXYYjMUBIPhIDyqe1sIG/jrOlL2ig+E5RDf7CembkxK30jg7wtHPKoWI2wBCpKa/eg0m48F0
	xZsTu2qqOYiEJwKicv32LxMzAJ9ZRt2qWo=
X-Gm-Gg: AZFdTZe95YPM3U1ETJrI74TR6tvPsE6ynqgF6xf+XXIsvqzDJYMUaIXPFRJVjZ/EJuJ
	nXQVWhdJ8xA4F7IVrxH23ejpHxAcRf4BF4OrCL929vWKnP10g1s2Bvdc7/BuZPN4HQnkT0KvrGn
	pd/NiFpHkLWCurC1KC+zz+uMgdvy0N1beP1bKFeqPtaKdkuN/fFTiLBeKoIes+xmZMs2BnR2gJC
	ec2uoP3LcGaTLmdu+OSorLEq93eFWSlz60V479b3xgx3LJ5R88IwMEPgzvVn8FJP6x3173jwU02
	cnTg+svH4XkrZm4lVPcu/8eRx/uu5GweuexiZylGI+6WGqo6GvyQIStnabyYsR62ieb2Ro6sXcU
	4C0jtocVsl91T4xjqewAz2RsH7wvLtMGKM4nsZ9BzqSCkZP9/f9qCSZIrlWRkXKbg0ew4Yu2Loi
	WNaU2SH/yg6uBrJtZJWah8Bz2UmL1mSI4vcwtD21FEvcs=
X-Received: by 2002:a05:6102:cd1:b0:7c1:9f20:36ad with SMTP id ada2fe7eead31-7d72b3585a3mr27244395137.2.1796187680919;
        Tue, 01 Dec 2026 21:01:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-99e6e0fa957sm3131948241.3.2026.12.01.21.01.20
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ba5fccc4aso137566251cf.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187680; x=1796792480; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B97TEWyZiRFyoF6KiqD/CDPcd0Sem3+CkoiRLLp0T6M=;
        b=WNCNHF3cUILEJnTvvXe6HYE0DMNa1aVe7qtKG1nzT0RxgC0vr0ksn9QOfS2y7QikON
         9d4uvxJzpbypZUuKMdEgOpZkNoOxJ2oAaFWVDjrwlCaRUS2A2Urd8U+BT/6hRf2C6BT4
         g0mawFFJ9sBDNmrRzDYtRfpQhA8THHyYIaMX0=
X-Forwarded-Encrypted: i=1; AL+hErEfMQcwJ5zJtwqvDxjgml0jzpgxK+qvSEunA+mHVW5BFcaF7WXExHdVOIpfkf5pm/CIl0zogvBMuuhvgc8V/UIA@lists.infradead.org
X-Received: by 2002:a05:622a:428d:b0:536:252a:dbf8 with SMTP id d75a77b69052e-55d769e9f63mr736902261cf.14.1796187680218;
        Tue, 01 Dec 2026 21:01:20 -0800 (PST)
X-Received: by 2002:a05:622a:428d:b0:536:252a:dbf8 with SMTP id d75a77b69052e-55d769e9f63mr736901691cf.14.1796187679618;
        Tue, 01 Dec 2026 21:01:19 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884b5e9sm329104001cf.18.2026.12.01.21.01.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:01:19 -0800 (PST)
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
Subject: Re: [PATCH v3 16/22] ARM: dts: BCM5301X: WZR-1750DHP: specify switch
Date: Tue,  1 Dec 2026 21:01:16 -0800
Message-ID: <20261202050116.4063713-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-17-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-17-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210122_553067_3F6D7CB3 
X-CRM114-Status: GOOD (  11.59  )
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

On Fri, 20 Nov 2026 16:25:56 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add labels to clarify which port is what.
> 
> Use port 5 (gmac0) as the CPU port. No MAC address is described for the
> board, so gmac2 would get the SPROM fallback et2macaddr, which these
> boards do not set, while gmac0 gets et0macaddr.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

