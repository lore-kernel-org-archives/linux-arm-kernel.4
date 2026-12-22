Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA7A5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 15:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FNzzQaNg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dhqffrv/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RzXaRvJyQ/f/G18/h9haca3iB27xIAV1MD8s8My7LKQ=; b=FNzzQaNgRFAxFf
	c7K760r0vtM4DjbbG+5+D72/YO8LZWUUOUvNpZNmLodSg2Rpj/s6o5FMSEnbFDsjTpu8FmsqgsmAI
	9wFlFl4qj6lsdocB7hLOiuMrAa1zZf1eCF3fxD54c1HFJX8+AKVovPXUSv1qLtS12FwEuS9K5vyb2
	JR5lZFv7MWSqIZafxCWMfssIvuUxf1ApkwVaro/0LTTNuH36JtcZelsSmZUdyaqBFJ0rriEbrRTPV
	uhGL3f4pk/VoRRSqNAiM/HJ9mHpEiFLcqawdoHIWekJHFlYn8HgjHggNT/EztkaLl4rRhLYw/JABm
	vq1HL+yhbi8qJCYfbHzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1cp-0000000AvKQ-3Xax;
	Tue, 22 Dec 2026 15:18:03 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1cm-0000000AvK7-2kTf
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 15:18:02 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c599178442fso139657166b.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 07:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952679; x=1798557479; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RzXaRvJyQ/f/G18/h9haca3iB27xIAV1MD8s8My7LKQ=;
        b=Dhqffrv/rriudd1NJo3iGbB/9+7NgraT4AB3COtRx1RPZ8rzzdk10n+DKTk6fXtTDj
         PStp3duEMFxmUfI1Eis923zic7tZ/w6b2ejzLX5znFo2NnEcyLNq+YRRkn+LFAJYtvRx
         BdXG35ZRBs863kHNYNwHJP/2BtSay5fUVchR7gp8+AoqEy++8W0jSGixYxh6gYXYVMWZ
         wkbNUMCQYETWsDYbvU9NmObm44kL4TNpX/rGanwjK5vKoGbbNHgasTZQ33h6N/BzGIhi
         JEqUgVrIrbXbyh2Sbm9xKsJRuVhDTlI6ZIu2PSQya91ZuNWYxwb7iCOuz/GoEAdVvZHU
         doyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952679; x=1798557479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RzXaRvJyQ/f/G18/h9haca3iB27xIAV1MD8s8My7LKQ=;
        b=dh7HcIGLyRYrAtWeRYOgwNy1M21ZP2Kn4H/9HC0kcfg2eZVGmMnm10fjcxbEr/wRXO
         NbEk32AhFMeW1Od1Jy+ViaJ+HJeQW7TnzUjwoA9YexGWgbgnRUdW1DvN1uT1xTqgwajF
         3o6iUkzhnr5lrBu27iDG72ry+p16dc1/r3d48/fDDYJ3Lks/+qt5j8oRXFTZ+QnnsJ+h
         n7+8i059Ba8fHzXoubMfTExOouZkC5/mQv6jYVFrHP0S45l79pSidKw5z0z366she5bI
         Q93LYRgiPJvcLaRcLcKdByJKcEXoBqZgYAXrc7Han88VoiCaCZOu+Ncvr/2LpfHXF5ew
         B/og==
X-Forwarded-Encrypted: i=1; AL+hErGJx7vRuSUaSzQH9lPIKj54dIV6cc55AAiwBLmwu1T5uUR1BdmF3QwzpL/cwN/euZgMeoiFJwV9eKIGMRHVSg5n@lists.infradead.org
X-Gm-Message-State: AB4q+uHKejC75HV44C4Omovq1MI/ip60okrUhj6ff5UUlejg937k9WzU
	fUMOQ5ftjav5ppo0RH+wOsvq3eR8ai0NIIJXWPfLMufoEHB8tqtehfJp
X-Gm-Gg: AZFdTZeDS9bfjdQYEprU10/EgSCkpeK3j2tIRprrXw+s12xU+mmWrO7uh0k+AOaO5Sh
	KLlKsC0NETUIFKMGU9Hq+1D+pqbrbwo20mYgkYsAA7NLM59hHCS/SnEtL3dFOU9DeeyDBHE/Vzm
	qjQzrLxOiL6t5OdR3f9FqM6bHhWZ5Oj3xVypun2w8EmFGo7ehz8U99ZgqCyykI/oHCilNnn/Mf4
	9rNS5RdEEl8TsxBB0vZ8U+Sk1LKxQeav8m9vnCbkTP9EuSVXJGLq1tOJ5D73d+SYFGtfH8TUFfO
	igKN8EdeSfwWSU0AAC0CeKu9te3pxLmO4sMxujeI90QgtTpmWHtC8xvqpgVMi5nPE8y7WElfDMV
	fVRRVd70iFjG5+bjUQIeG8HdYyesEHoQAOdOy7pREYjTZiOFpF2PThnfwepH9Dzs+4+Xr0RV3jb
	/DOwalUj3DZnveVWEKa4Ot5UbN930fVhbEDTOJiqZmLyK/H4mcg+MOA2Uyqr+ipPakLps2YvHjc
	jjlrfR+f4Kbq+LoAHFzICI0zWaIn5xnGaUmIh/qDos2amcqv9SBISM/vtxsx2bwddrPeEIdRfIT
	ItwZBNEBc/k+zVd+IZjnFbXQGiYaMxDaWahcPTTbAY/EMXncBQum8IbffSlcrw==
X-Received: by 2002:a17:907:b41d:b0:c55:f461:21f0 with SMTP id a640c23a62f3a-c59ea82c01emr171225566b.30.1797952678486;
        Tue, 22 Dec 2026 07:17:58 -0800 (PST)
Received: from dev.Default ([2a0c:5a86:4d07:5000:3c0f:a5ff:fe86:2946])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f60ebsm254196166b.48.2026.12.22.07.17.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:17:57 -0800 (PST)
From: Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: =?UTF-8?q?Stefan=20D=C3=B6singer?= <stefandoesinger@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Navid Ghahremani <ghahramani.navid@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v3] ARM: l2c: honour status = "disabled" on the L2 cache node
Date: Tue, 22 Dec 2026 16:17:55 +0100
Message-Id: <20261222151755.1124225-1-isasmendi.agus@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <d5b589f6-3f2d-4ba4-adf1-e90e3c0e6204@app.fastmail.com>
References: <20261119100922.2722103-1-isasmendi.agus@gmail.com> <WL7WQU0STBiX270NzP56bw@gmail.com> <d5b589f6-3f2d-4ba4-adf1-e90e3c0e6204@app.fastmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_071800_728439_8B9F0C98 
X-CRM114-Status: UNSURE (   8.42  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Arnd,

On Mon, Nov 30, 2026, Arnd Bergmann wrote:
> Agustin, please follow the instructions at
> https://www.arm.linux.org.uk/developer/patches/info.php to add your
> patch to Russell's patch tracker for 7.5.

Done, it is patch 9533/1.  Russell applied it to his misc branch on
December 20.

Thanks to all for the reviews and tests.

Agustin

