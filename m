Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C468606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZRELsiMv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ifjKKmaK;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=G2ZYnrDC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YAD1BnGZYttbVUg6hqtQ+D0Oyc9bwalikbRVRY3ht0A=; b=ZRELsiMvEhQpiB
	25soNsifgColm2UUR9py7h738im2CpNWUO7amlP/NID94zgxSfbSoZUIE973Vt+Ol9Pr4+Pbigh/2
	769gXEkGKcXGwK4R605FB3odauFzzMAkyhlJ8X9wmXsazEqunit2WmYvt7qyaphGRiZXpXXPoo07g
	WVs2PTmGJY7HlHtXdHQxvtxy4qm9WyE6uJIXkkD41WbGx189drmrtQdJdEzillUSMyIc8CtAP/6wg
	38216odI2kqlka+TlGOH02lGblSxIvOGjNC/ZROPOfsfIQJNo2J+JlgD+Fa+iFzqwtQZKp03cW4sZ
	QQPyekvf92mcxpelu+UQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcT6-0000000AF96-2WGy;
	Wed, 02 Dec 2026 05:01:25 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcT5-0000000AF6A-15kt
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 05:01:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=YAD1BnGZYttbVUg6hqtQ+D0Oyc9bwalikbRVRY3ht0A=; b=ifjKKmaK9MFftE6Spf4vZSQGX4
	K/+EgcyIyAA09NS15rEgAKp5+2D2+Wei9F3F3ssw7jAFuWK2ek+qhb7hoKpZo0oPtCocAywJmlFsh
	z/FDw1Qn7OctbfkLoc8iBcEFCI1fgjVIhor3/DxymFH0wGGJ5dAgoRWE7Hkyx5tILJ+MXWLmgjVGT
	sZspwkEHggjGA+3BWpbOMUgNgJs9RjhbgYkeHUpldjXVEci7Iv3wjyR6QOQHC5Z3t9EEBhaDuC217
	TpD0m8/6s1TzsIzsDiwRe4ZMSrL2LcaKLFUcvUYPuzj+2H/UZBHtBr3rg+4W0RydxN5ls/PZjNo3u
	jKgRaWTQ==;
Received: from mail-vk1-xa64.google.com ([2607:f8b0:4864:20::a64])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcT1-0000000BoOG-2TcQ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:01:21 +0000
Received: by mail-vk1-xa64.google.com with SMTP id 71dfb90a1353d-5eac6c5f927so5161023e0c.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187676; x=1796792476;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YAD1BnGZYttbVUg6hqtQ+D0Oyc9bwalikbRVRY3ht0A=;
        b=pZ0tDn5w2bymZ7Uq4lxuXKUV7JABLEHqtDPxmerI0/mEuqRFbqmksGp3pWGrmk1Kib
         W02knhl7YXXLS925v1MLTB7tmt5JjFRWJnRGBetZWeQ+TTGc3Ne2s0e93t0ffAG9U7Tp
         2FW0Iy2uCc6AOycuMCRYOCNBBYvjxig4hyDEwv4Ysnux0dVL1aoNYoj4xZCwCVnnSljf
         bKfoDwET0jRqHUyV26vpbxlTtWKOSkkESnAJrRAUKQ6icZDyadaZFLwjRke+ToDKjIaa
         2PuadpyR6jKx9jIyvDj5lN8tmnEXPjVZ92VjhIapvpkXKxY2mNJlo/j2ugfCCRuWiVmw
         LU+w==
X-Forwarded-Encrypted: i=1; AL+hErFzEbN82A8IO/jIWSTTlev8IU/kuZogzaHqMPhYoJeThtbfdnWP7N1YIA3zhnzDIQpcDMTzbsypjBED7sexm3On@lists.infradead.org
X-Gm-Message-State: APuU4Z+twab38Qf5By8grD3zABjrATycxX+woSgnjSsONYWxjeH7Aeot
	55aiAceLtNj1fBWqfZIuad+C46Tw+cXU8YstbHdrpANslnpNgMX8qGDhHaGMfni/H0yYAYvH5x4
	T+J8roFWqXj4P4wOAWy8twJJlEYe1Vy7E3Ky2QgJz8ExYHdsKIkPDNcNx/eaw/YtVKrizFvxk6M
	fmhqBpJZCR3m4J+OsMCSgs4RMbOu9MvKfcr7xiAW3rncb0dEGXKGW8xLp9fOrdSavjvt+FSKCiK
	TTjuzHFkT411j+hpdb105UDClzmQrO1GcI=
X-Gm-Gg: AZFdTZcbMPQv6mlBytTj9LGWKnWZr2KUMrvTcMX56qIoQTMx151pEWtdbZzrxUjMlhE
	yGSlUMoSbkpS6aGEYTUiktrSd4DWLIQqkIvErkr26Kv6+xtAKc/WG6Hx6aM8s2AOW8hmhm75+db
	QTuVEwxAxmPIUDMP6zVJD7+X5hn/nwjdELx2Q7Vy8aJEFxHGJvWq/Jda0ZfVPfAnj6lWg225mAG
	Jc3RwNrqZSzqPZkeosjJq78ONa/IndIFllkRdT5pDxqIXmFbhE7x6Hyz2VpI0v0pJAwmkSBkxPL
	6Nm2bVtU7NVdso6UkuqtTvzfkd5GpAbS3UhcAFZGUr9I5cLeJoA2iLmKhvcAIW1F0zfoglcyNot
	FCfCD6dFxyEYXrCitSmkTRPbOOyVrpibAK/SvYNodwlyP196MuLF7Q4qJ9qM/6CYiUA8X29jJsu
	9MjFeNT8j4BaQY1k3nQUp5SnGX0LjK0wuymq19Nl97KCQ=
X-Received: by 2002:a05:6122:9003:b0:5ee:b4a:681f with SMTP id 71dfb90a1353d-5ee8af6c710mr24581362e0c.20.1796187676328;
        Tue, 01 Dec 2026 21:01:16 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-99e6e1b3904sm3028699241.19.2026.12.01.21.01.16
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:16 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d62b80650so292401311cf.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187676; x=1796792476; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YAD1BnGZYttbVUg6hqtQ+D0Oyc9bwalikbRVRY3ht0A=;
        b=G2ZYnrDCl8MDwpCvyF5KV03hRTzPwHfGR4OZa47azJI4LE+8MWDC537jdvfCFPHzH1
         Ti+11ye+FOgcBP6fPk2c3ZSQ0hwhclusmrAqQHEVGDM1Gv3Q4zeewmeFIjCsA0tlYFGu
         tBcMJ+IeyGrpl+sVwgJhFR9WBQ0DlwZ5zu3Ss=
X-Forwarded-Encrypted: i=1; AL+hErEv1xfKAwc198J+EWp021Ott4fsrhwQN6MTJpZn9dEC6mqxBlhyLqFmOwkKqcX9gtDFr21Jg/R9b4J9Yyb+6KJd@lists.infradead.org
X-Received: by 2002:a05:622a:a90f:b0:55d:bc9b:ddca with SMTP id d75a77b69052e-55dbc9bdf6dmr360680061cf.72.1796187675750;
        Tue, 01 Dec 2026 21:01:15 -0800 (PST)
X-Received: by 2002:a05:622a:a90f:b0:55d:bc9b:ddca with SMTP id d75a77b69052e-55dbc9bdf6dmr360679871cf.72.1796187675369;
        Tue, 01 Dec 2026 21:01:15 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb418241sm2954966385a.38.2026.12.01.21.01.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:01:14 -0800 (PST)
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
Subject: Re: [PATCH v3 15/22] ARM: dts: BCM5301X: WZR-900DHP: specify switch
Date: Tue,  1 Dec 2026 21:01:12 -0800
Message-ID: <20261202050112.4063574-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-16-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-16-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_050119_796485_E2ACCAD8 
X-CRM114-Status: GOOD (  12.58  )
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

On Fri, 20 Nov 2026 16:25:55 -0800, Rosen Penev <rosenp@gmail.com> wrote:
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

