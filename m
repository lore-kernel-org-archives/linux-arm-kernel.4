Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D01606A331
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FdZ3qS4w;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HkQc1jM3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1/l02WYwzbZr8D96Ag5ax70Qljt3SK4j9117MG+SZno=; b=FdZ3qS4wkhiFdq
	Gdzn+9oYKnaw+gp6N9rlYfhus3gLVcPMEkTjKd0pms0ZtnIC42VJENPsIjsQtTd//3W2FVmUhmOb4
	wnO1hGFME3GbIHDBYTPBUWx6CdDy4gabVQRACjmfa2/QEpaVNYudT2NRo8aHH+AzUgAfFWk975SOW
	sxJWZ+xm9IHf3XI3Gdr8uh3vc2qB0/O8IWJmwPzpDd9dttEf9AUm4F56V4DwRU4Tyws/mS7imoeOs
	vp26e/ttEuH6dPBZMPOi7gWMuOqjVXSKenzzA93IPdMo6mGVHSN696w05IxD7MxuBvUktDfNDSH/1
	WM88vQa1ZiqDF/mRqNgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcZb-0000000AH3G-04Ub;
	Wed, 02 Dec 2026 05:08:07 +0000
Received: from mail-pj1-x1063.google.com ([2607:f8b0:4864:20::1063])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcZY-0000000AH2Q-2NCA
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:08:06 +0000
Received: by mail-pj1-x1063.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so7117451a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:08:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796188084; x=1796792884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1/l02WYwzbZr8D96Ag5ax70Qljt3SK4j9117MG+SZno=;
        b=OvuEzKvX0chUY6ic0mi/1+CvFepxPg4+uvrWodys0+4VnxIrs68WUP+DrnhmVH9F60
         I5erA9MR/oksH/S4itxz3oB7Hh6q9x/9hM4Ph7jo2v2qAceEljK9yKn0asGL9SfwkF8o
         Eq0P0NpMvABDxaL1yUhmF8qxxH5rMWSLH1VbCMCC9XO78FcSCFWa4TilKI8VDE5brAkC
         CKTG4oFuccZc03XV4a68+t2kJRGJdNcT4CWe5b4DW4kOd/ki85f5/rGZgZ8GhZCSjqgH
         Ca8XAjluTpc9KQU5OtUARPdPXjj/kB05yxFJOextXdrq1ViiW6uQbKIqCZ7tRBN7b7BL
         2eRA==
X-Forwarded-Encrypted: i=1; AL+hErGTnnbrURKR3trrDnch1o5ynsLVCJVBxZRSACWcUUHQOTs5ntdehfc9gZETyuA+c8mJ7XGUBw85mspyzIuR8obm@lists.infradead.org
X-Gm-Message-State: APuU4Z8RXQMsFsKRJdyHgq47lYbzR13D1cL4dGfrQdfcmrCXfCvUWv7d
	6bS7GADM/q3llNyMEI6L+A0nU5McYaJtsC/jTaX6gEjfLUYVf2YcrkW3rA0udW1kX2OU0D+VZAx
	e1NjUFCTK6B17+4V5CdwbF6tq/kHcAUywAwIzowfMgIsYAd0lSN49TvuxiIXOGAmBOfFym2ubtf
	7Efbk39HmCrf1iIYZHps/1HjTN8VzU7e4XHl3J9k1tmRbj6PJ0IMwcCnoOiiZ2i02PtKS2h7bxC
	lDfHFCF6wnudzU9pKceM9WmA7d6bJ8iq3c=
X-Gm-Gg: AZFdTZeU7n/8+t4K4e/85cuRbsOb/8NItYqdnTQkwmLWS1tR2hkYTZwrUSLiOA7p3cZ
	VH1M+ISBq2NJ3NYCEq3jUguiYjXQ6xUlmQZo9hpcttVGI0b02uOyxay8ocns5J9YX0np6aueFUY
	eh6wgRLmATVSJtR2k45iYLtaunCswAt7SkDJMQpJpl7xCKWTd+Ox2OsP9xWTcbdOz5c7yJV4VJA
	RLdJeltlwU1/z1cups4H36fqcC3dgc9cukwS2RaVvwWERs7mZkQ+YWaCbqmRthkxMDqsF93wew7
	2wyUpNFsilISnxyJ0M0kEzHRQFSRkoHZEkqxL/jnG0rN/ayAuNLTn0AjYdKzcGAdPdFp9G/4pSW
	ZTOGUMm88sd1mIgP1S19acWugxfpsCKhp308P1bZTniYTJBX4TLAeg5QNPhKTPTtZU5Q4eyl5mY
	ZdHh1fxa12mcmUGQ0ot3VGMreJYjdYDCF1W1USwx9K
X-Received: by 2002:a17:90b:4fd1:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3b41cafdc52mr38528100a91.44.1796188083800;
        Tue, 01 Dec 2026 21:08:03 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b411775fa6sm26184030a91.1.2026.12.01.21.08.03
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:08:03 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0578f1d51so142252195ad.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796188082; x=1796792882; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/l02WYwzbZr8D96Ag5ax70Qljt3SK4j9117MG+SZno=;
        b=HkQc1jM3C7WhG5OglHqBsNgK2GgSBaFLT34HNKZtMtfFJXsDf+Kqb+78wJTDL6RSBi
         oYnusbc/uFZEc1sohSFYdcBBS68fxtZF8lrIsGLre3Dk5lCmJS+853tYqThMdmGh2wOB
         lRyQAbrPj3qRRhN7wVrYVTA9DCBitzf6ftAqs=
X-Forwarded-Encrypted: i=1; AL+hErFSBML9EhP2XYDPn04vGW3lTeZGvmcM93V4eG+pFNWI4UMPn13DuctA6emsmbt2h2rYt9MlMoW5qmKPEb65wssM@lists.infradead.org
X-Received: by 2002:a17:90b:5543:b0:3b0:a1af:e4fa with SMTP id 98e67ed59e1d1-3b41c9e4290mr40727457a91.24.1796188082071;
        Tue, 01 Dec 2026 21:08:02 -0800 (PST)
X-Received: by 2002:a17:90b:5543:b0:3b0:a1af:e4fa with SMTP id 98e67ed59e1d1-3b41c9e4290mr40727432a91.24.1796188081593;
        Tue, 01 Dec 2026 21:08:01 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7c6513sm30335697a91.4.2026.12.01.21.08.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:08:00 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Artem Novak <artem122novak@gmail.com>,
	florian.fainelli@broadcom.com
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	krzk+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	robh@kernel.org
Subject: Re: [PATCH v2 1/2] ARM: dts: bcm2835: replace deprecated LED fragment on Raspberry Pi Zero
Date: Tue,  1 Dec 2026 21:07:59 -0800
Message-ID: <20261202050759.4066012-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261122101759.206056-2-artem122novak@gmail.com>
References: <20261122095225.200916-1-artem122novak@gmail.com> <20261122101759.206056-1-artem122novak@gmail.com> <20261122101759.206056-2-artem122novak@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210804_605608_446D942F 
X-CRM114-Status: GOOD (  10.39  )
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

On Sun, 22 Nov 2026 04:17:58 -0600, Artem Novak <artem122novak@gmail.com> wrote:
> Preserve the leds and led_act labels when replacing the deprecated
> LED fragment with a board-local gpio-leds node.
> 
> These labels are exported as device tree symbols and may be referenced
> by overlays.
> 
> Signed-off-by: Artem Novak <artem122novak@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

