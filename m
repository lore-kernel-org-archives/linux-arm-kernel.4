Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9672606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H8L5p2VO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=2Dgm6zpZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+gTLOUMD4vFCoPQsPD8++1EkhcZcZCXZFC49ob7kmM4=; b=H8L5p2VOTkDNSTv7wF9lQ/EkyL
	h0g0SUbJbOM6uVhUMhC1jpFRWOnTGtmDoKWAnHpeyF5J1gmhsjtdUU3FQNZtYMcv6xpLolL0Edy1c
	yvhWa04rC8I7hZ/cPAGf1I19azc4zz+B8bYGDIg7/+MZyVRf75aeAN/PogytYpB7/bmJU6E2He2Hg
	CsAQLCm9E+7HyupGU8or2SQKCwvKtlpMV9zIATPgQcd84gIwoyq3a6o3RsnQi2loLsf63GTBZdVyF
	B+pTkT3suIzhg7SE9ZumVu8VaFzhc15HLioAL5/ZJn1TJGxZn8eyVwJxXKnGT7O86mOdADNbU38no
	UKHi2nSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxPh-00000009UEc-3wjP;
	Tue, 08 Dec 2026 15:47:33 +0000
Received: from omta036.useast.a.cloudfilter.net ([44.202.169.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxPU-00000009U2H-45ro
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:47:31 +0000
Received: from eig-obgw-6003b.ext.cloudfilter.net ([10.0.30.175])
	by cmsmtp with ESMTPS
	id afoYx8LI44vCDaxPTxF4n2; Tue, 08 Dec 2026 15:47:19 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id axPRxO5uLXduOaxPRxYatF; Tue, 08 Dec 2026 15:47:17 +0000
X-Authority-Analysis: v=2.4 cv=Xe2JzJ55 c=1 sm=1 tr=0 ts=6b182685
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=sfOm8-O8AAAA:8
 a=Y6OplDO7Kq8FKKKRV2cA:9 a=CjuIK1q_8ugA:10 a=qW1m-ESewj4A:10
 a=TvTJqdcANYtsRzA46cdi:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=+gTLOUMD4vFCoPQsPD8++1EkhcZcZCXZFC49ob7kmM4=; b=2Dgm6zpZhPY7nJaUdNS+Bc0yAD
	O6UHguhBAKy2HYSGyELoecJnwwG4eXTTDtZpHDMrK480ztPHqJvxQfqkNLbC7zbnEfGm/qyw4J0l0
	/SyljmzUJ7uyyluhS9NcTkWlFIKmHGmik1JXjfH+KWEI730iGpPCWaAS8vjn4A8air8cBgQU1WyBJ
	B/Ji2ikefwb3Kzscz+zOTZpvAhz0MUwO709MGFQesD6jPf02jlDB9m37oF17a5lULrt0bQ9AS3MlA
	J7h1Nsu5sP1Td/lQZGwQebzxpqohsDFIdhnFsE0jVgYgiIQQaFjlGUq6R7d4ikiazrj4qyr4UN4MV
	tzTMkiOA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:54764 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xaxPP-000000005XT-3NCx;
	Tue, 08 Dec 2026 21:17:15 +0530
Date: Tue, 8 Dec 2026 07:47:14 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-serial@vger.kernel.org,
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 6/8] watchdog: mediatek: add mt6768
Message-ID: <7ea17d60-af22-4265-a471-3527e2d6a7ec@roeck-us.net>
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
 <20261126-6768-init-v1-6-abc364a2447e@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-6768-init-v1-6-abc364a2447e@protonmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xaxPP-000000005XT-3NCx
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:54764
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 91
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIP3ZFfN5SY0jJ+pXVoxtRS6qTExxrGY7U/LOWd+gd+jOG0fxsTxxCWDq1AKyMXiwXIkpeW9nNZsQq6S6E+rPTKY7CulCW1UzY16UFktYhyjVPyC/m5/
 lPU+WZCO081nTMUMqkxTPn4NZ5yP9xAN7V2slNAtHr804jna3qcGg42160XVNUqLrvTo5uyCvZKTRIS9k0q8Vd+6ILE96L+4/+moWuy4H+bQxfIv619dTyqO
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_074721_173184_A6619AB2 
X-CRM114-Status: UNSURE (   4.47  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.1 (/)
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 02:39:59PM +0200, Roman Vivchar wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add support for mt6768 watchdog, which provides 12 software resets.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Applied.

Thanks,
Guenter

