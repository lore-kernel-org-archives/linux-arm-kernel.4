Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 258EE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hzn/4Cuo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Y2Am9Fuz;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NQrY5Bqh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NnqPZP4yp8S/00x2mxEHFAbFFwkrKWl8tT79pS8PqQQ=; b=hzn/4CuoR9muC4
	VzC6FAs1Y+jIW6IVJnLO+RUNh24YRMj/9oFmfXMpJINvlTG/IMjjUrJ0oeV77GNrrRDAcBf9C/T8+
	ELEGH1TbqOaBcBotHNfOPPmong8i6MTOyIJzdAF5c+20fwrD2hA9IQlbc0swH8YPwSioRpLXhoJzI
	ruqPmhVDy1M1pKULLxdL1ku1u/Rjs/uik403eNsi9V+8blqMIrVFYOOZm0ILcFgRVJUODFFJNRPR/
	Fvw9hjeMbuBuR2N71xJeXewHwn1PWY/d5sKl5+RdIIyyEAmitIj4Z+rIaJDhEc9qEd/4TR+3V7DSS
	TNBh2nf4ljToRVuk2daQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcTY-0000000AFX0-01mq;
	Wed, 02 Dec 2026 05:01:52 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcTM-0000000AFMj-0jfw
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 05:01:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=NnqPZP4yp8S/00x2mxEHFAbFFwkrKWl8tT79pS8PqQQ=; b=Y2Am9Fuz94Kj2eq7c07faK2LtA
	nYHWN7sw+qsEIiFPdXpTotNxCOpCpxZk9/zxnWv2pNDoabR/f+I/VyrDdPgxqN6a1YYL6zhEXNBCu
	zSoX6HZd2uPzYlpUS5KdK+HqXrnrrQSq7BUw8wcx14KNOFU16BjpzgbjgUETQbarrWMXVwDBm8DKo
	y3Cc40zw8HbtB+mF5NsokzbZSNnwpH/7GR0UeJ7bmi9qyyP3eVfrci7KPORxo3NlK6VGmTBKoL78T
	wOEo9DbwxvDSDLjNCu+ugTwbRcWE+tGurQy07QFqALMh5unMb3gTwRA4KwhS1/lFBtZ+wzFGQJuKO
	wxwCHpmQ==;
Received: from mail-pl1-x664.google.com ([2607:f8b0:4864:20::664])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcTH-0000000BoS1-1exJ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:01:38 +0000
Received: by mail-pl1-x664.google.com with SMTP id d9443c01a7336-2f0213202fdso64711015ad.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187693; x=1796792493;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NnqPZP4yp8S/00x2mxEHFAbFFwkrKWl8tT79pS8PqQQ=;
        b=EaU6jicNrutb6ePSBG/8Aut9/hdmwEhN+Rc8sm3ngM7HdxfUTLE6x6f1uSpKeSEbzK
         EF3zpg59EzzoxMsawfusDh8XHaktv/ixWTu61pal/vlGtDg8Lix3ZQ2Yp/ks7pTTu2pT
         Zq8Fy7F+sfVU2o3v+ljwfTRvemGK+4JqRZFA9JtPLydbabzq+T3iOidD3Q9pR+zydVv0
         HjRqIWQGcFgTtTX0uSBt0mezKw5zX6YgfkiuHUbqq8Mru3rYwk+Iv/MKW3WpwowAcyDl
         KEW96kKtT0SD422f5Zddj3nsxhg2RJT8P9Ho5GilMEMLasgUx4Cm0irH9+uG2fC/jS+R
         EzYA==
X-Forwarded-Encrypted: i=1; AL+hErFKf7mDRmSCgIZBIIGLh1nAE1UgpO7+ivuWQTlhFpKCG3ACpAIvU4rm3RPE1RwYbECp0YSOLqIejfOT/tNA9+T8@lists.infradead.org
X-Gm-Message-State: APuU4Z+dEGKIkUlfJhL/diHh3kNcXP8pKftEu6zd/XR5Xgr24czNXtB5
	h/0BSfiS2MzUTQjDKjgVyww7+FFu5bLFCTJuLI68JlSrpBbqrl72HmM3dJIzeg1zkJfhqtyb8ne
	DU9YdveeHnEtBKM4DNghcm3WhHOeoioMFOcVQfzTWhE6DSsdcoGBv7vOzN+3sb8bASrBvUunaRC
	LmzzlXxclV4Y0dm8MjL5HpxUPOw0ip8Za6JOa+kU4pk0jU1drGVpj3PIXJe7Q0I0lsQnFrr28Mm
	RhCfYZiDav7IwsoO4ENVfoAILFfGQu+WMg=
X-Gm-Gg: AZFdTZd8gyGTCV+xCIfCAuDl45JWVEKuk1dNOoHqgWyAHVt+YttjsrQ/C4OPK+WW+my
	Jq3ry6Xto0nb07WpEbwptSgq7FUkPtHaiYCbKjQmQ7U9LrvwF37zoGi311ZlviigBn54FNaMg4v
	tnzv56PmPEB3jtIY45yxbn+2dbo39QlBQMy3Vchd+HF8wFGGvrOxjcxPu9gCL5c0t+fPXDiRItr
	8xDb9frcOnvNkmcRTDVlYEOEmvAPu8AuQeAw35HX0Gd2fzj4xxcIgHqFfkZef81LnUPQQ5YUlb4
	OFZkVSFguA4XYER8CPLQfJ4/rxYsdy3POR1Mvus2DhccU5uCwvPmOFS/B6/4Za2OdDI33TS3Li6
	SKASiixCFnQwtNfagtO/lWSZuiSy7FYTGVsfGrVvSK/tqIH8IP67Zh2WG3rbeNtTA/3NSU5fLbo
	eRrd0oFgCgSGUsYrb3IV5Xlye/w9zNTFDOPUHcT4xvTjU=
X-Received: by 2002:a17:90a:e70c:b0:3b4:22d:e078 with SMTP id 98e67ed59e1d1-3b41c7c238fmr37840257a91.1.1796187692679;
        Tue, 01 Dec 2026 21:01:32 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41cfc5245sm8791912a91.0.2026.12.01.21.01.32
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:32 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ba5fccc4aso137569931cf.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187691; x=1796792491; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NnqPZP4yp8S/00x2mxEHFAbFFwkrKWl8tT79pS8PqQQ=;
        b=NQrY5BqhrHT6E8KwAGxghkq5INmU3b09iCx9jvdsPV7+p83Ys+B5Xx2HxpjpuenidW
         srWjE7qXhWxtkuqgeXiqFYmsfwsTUS0SejNWdEUAzKWjvV+CSKLZvBJRDR5VqbKAGm20
         PkaFtATIuG7MmVk0hrKWa+EmSOeoXnl2+4cOY=
X-Forwarded-Encrypted: i=1; AL+hErEFRT4aBQ624hgNdQHBY+daaEPQMexF0+dLaHLWLkbd/r1fB1Z3MH8yqldbk60ZDWzyIzPxF5PhiWMDXQocgDvp@lists.infradead.org
X-Received: by 2002:a05:622a:5a1b:b0:55b:8632:6d42 with SMTP id d75a77b69052e-55d769ea681mr742857431cf.23.1796187691234;
        Tue, 01 Dec 2026 21:01:31 -0800 (PST)
X-Received: by 2002:a05:622a:5a1b:b0:55b:8632:6d42 with SMTP id d75a77b69052e-55d769ea681mr742857251cf.23.1796187690848;
        Tue, 01 Dec 2026 21:01:30 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217fd18b2asm186555006d6.21.2026.12.01.21.01.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:01:30 -0800 (PST)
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
Subject: Re: [PATCH v3 19/22] ARM: dts: BCM5301X: Archer C9 v1: specify switch
Date: Tue,  1 Dec 2026 21:01:28 -0800
Message-ID: <20261202050128.4064007-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-20-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-20-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_050135_539541_DDD94183 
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

On Fri, 20 Nov 2026 16:25:59 -0800, Rosen Penev <rosenp@gmail.com> wrote:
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

