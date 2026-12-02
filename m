Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64608606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NoCBm8gt;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KQbhPRCF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LM1mPkkcIT2ag/pr/xH7MBo7mUi9zRAPRBEOPvnaAUE=; b=NoCBm8gtr/L5k4
	11FUbUA/b3HM9J56/98eqlmxzjOcQoQGWgykUfgIpKblrAYOsvYzeJvfPQ3I8UCSM0x2+sv5LHCyh
	jr2cLoDX9G7+1D1BhDFf4wWQvH31k/UDFk1VtywDOKBt6suKGBdFyvpOc+aqOZ97b6HeXQCE8NyHA
	x7AS3r1Gpx2xgZKrAREqvZFOVknsb4WcU9rJ/HH1ujh9yu7bH+eUY2T+z4yHYdedB5vkbf8IvahB6
	yoxmeNX6kpOxU220ujLmDBbJlE2btuNVJheSwyHUhKkCtaULaR5QCtxnPoSfKVou65ItetEG4oOJ/
	aPSeDs7ufG4jlbkPVgOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSG-0000000AEKy-09uu;
	Wed, 02 Dec 2026 05:00:32 +0000
Received: from mail-vs1-xe61.google.com ([2607:f8b0:4864:20::e61])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSD-0000000AEKP-3P0M
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:00:31 +0000
Received: by mail-vs1-xe61.google.com with SMTP id ada2fe7eead31-7d2dc1ac787so4029553137.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:00:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187628; x=1796792428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LM1mPkkcIT2ag/pr/xH7MBo7mUi9zRAPRBEOPvnaAUE=;
        b=OanBGSt0EsN/vl1tk53MKs1MKv4Qd5voF1+ULHPnx1DA0ue7RlNEsKCdJTHVRennFY
         7ZEF27DRdbkCmM9LjimPmbgXfcupWWOlEpK4nG+gZMl5voqHrV0ONLMXXf0ljotDBHcH
         i9q46Sp9EgxVzb/o803undYBtWFGV5aj4GXD02fmij2i0It96XkjWiLj39VkllCQn5Op
         tJfkfOSIo0yU19EVAsV2v046rgjrTG9dbJA6M+idOmJeKNvYicNBeIzah+TJNc2sLhT5
         0eVBnAyZBd3FTMYt3AeFYYraQ6JVSGt2DJKtMwsBc5YQfK5lDVNs33N4UEIgT6X3l2f8
         Z7MQ==
X-Forwarded-Encrypted: i=1; AL+hErEHuMhPpnLtX13dKVE0MzUZ+jpiBnx2GrClXsuiAQbMXbpvmVp8lY+TdK64EXZeoeic3tCELlCbmByzOLzf0yRx@lists.infradead.org
X-Gm-Message-State: APuU4Z9eFAKMMtDsR9vyXW2mdNf9BebaECB9RFQiNfrv6gzYaI2HuNzf
	E7JzN9M92KDvT+SWdP+XgkRaXbar4h1yRJKdqViP84diXy9/fweQtB9xm2I+HxSN+RtSeuscVzu
	IVPEOYscZqWUcB7O4lWXSbEqaz1vWX9BNHwj6nFQR32KYyCOOCYqTkJMRk6XUirMP8rtU7PEK25
	+zwAa5ZgjuxbgRxXYnVr2rlfeZYOR/yvVS+5Bn6Tfh7PT2EAkAYpzBdF3sB2qZVHPlNFP6kyxy/
	58MxWGmTb14kjFqxkz6LR+KCVVC7wmlRS0=
X-Gm-Gg: AZFdTZfPtktYNmO7bS7ZeqTc40catmUWELmsIX+G4HazfBoBhCx0NsdvZVtWGugXWdI
	GiTZY8idS4GOhX6cofYs1fDMmtrWeRrhTSJFNuO58cwy+DWlD59xLcsAvR66l1Wy3Gx/WoH1fBA
	YyUQt8mH8v4v1GjJ1j47q9OdoNeh/lAxcrJWgigwc2WG2X68qpZPFzcFfjv9QxxpFejqwHbUhfE
	kmffiDEJJ9D8C+ScgF5OO5RhfaC43Ro5H6AwRDldYO0CdaTsTysimgTLST2bn8z58G/kj79nHYN
	eFydIJ7spkS0riE3ki89eTy6RGTrxZoXxSgM5xjDQ9UAG1L101gvAoSnODrtJLGSvraTzMWNeLy
	2q0p9ixoQqx4WrRbFz6iT0xUr2eo4nUqZ5GUs2fsWC9U+TLxajl36Vfmt72fEtUVAsZ+70HfVJb
	k5e4bNr4WyIo2Pr9f96uCpKjKqTmis6V81lLTiSSOX
X-Received: by 2002:a05:6102:441a:b0:7a7:366c:92b1 with SMTP id ada2fe7eead31-7d73945feb7mr24124258137.23.1796187628054;
        Tue, 01 Dec 2026 21:00:28 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-99e6e170197sm3012778241.14.2026.12.01.21.00.27
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:28 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53661e036a2so212816071cf.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187627; x=1796792427; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LM1mPkkcIT2ag/pr/xH7MBo7mUi9zRAPRBEOPvnaAUE=;
        b=KQbhPRCFW+D6RuYWKSFfIrhSodh2ft9tFYAwoMID/IaI9XPW/AOUdl2MWgSMGvKO2v
         WLhs1lWPUE9jhWrC4gb7OzZ8Cbg89AEQn/Ae2fpCcgNP3nvAml//sNFgPSXscJtOG9th
         nRXrTYTeECnpzS9OeOdYwFWKNRH/2wVH7Z7zE=
X-Forwarded-Encrypted: i=1; AL+hErGjYysJVGP5P7jpOMjAD0tXX5htXsh6Yi4T6VDqgxj+w/mxt0eSSM6DFOhPgJeljbXFXmqoPy7j90N1eDMwHCrT@lists.infradead.org
X-Received: by 2002:a05:622a:2613:b0:55c:fa5a:b233 with SMTP id d75a77b69052e-55d76adeb7fmr782086551cf.43.1796187626931;
        Tue, 01 Dec 2026 21:00:26 -0800 (PST)
X-Received: by 2002:a05:622a:2613:b0:55c:fa5a:b233 with SMTP id d75a77b69052e-55d76adeb7fmr782085991cf.43.1796187626366;
        Tue, 01 Dec 2026 21:00:26 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55da87b3ba8sm227670851cf.1.2026.12.01.21.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:00:25 -0800 (PST)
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
Subject: Re: [PATCH v3 02/22] ARM: dts: BCM5301X: AC68U: specify switch
Date: Tue,  1 Dec 2026 21:00:23 -0800
Message-ID: <20261202050023.4062485-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-3-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-3-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210029_864150_D5A2ADB4 
X-CRM114-Status: GOOD (  10.88  )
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

On Fri, 20 Nov 2026 16:25:42 -0800, Rosen Penev <rosenp@gmail.com> wrote:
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

