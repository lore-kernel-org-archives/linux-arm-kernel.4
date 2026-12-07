Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC91606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zSX9IU1K;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=TsXe9Y8V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k6V5fWfygnryb2fTF9Z6QkdVX8/JjmC2hR/U47VjGPg=; b=zSX9IU1KlRAVdBXFgP3Oxr0ZQz
	8/kDxgx57MVEY3GDJ8chD96N1VpI6WjyGrNVST7K6eh3VXTkiDnStzvPj0pKBNiZmEos9weCl6zR+
	IYhGZHAdIbGCEJL9dRa2/K5rsQW515g+9asrWxK00n9Hb91qqek429gDRv82toxf/0eyatmRL67Cw
	JHeV7TO6xcXEXLMIGCGDzA/9O+rjfQVJDbOqvRD8xl6tcHkQimAKVbw2SUaRl0LA0Ems+yU3ibK2N
	CYXyr1u+LuPq1wonz+rGplPL5CmhXZRZ1XC3BbW4hyobL1CzVvDBFxC0HerQMuTDJB7UvqtQc5AWo
	9sH8B2Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagje-00000007Ywe-34xG;
	Mon, 07 Dec 2026 21:59:02 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagjU-00000007YsB-33xv;
	Mon, 07 Dec 2026 21:59:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=k6V5fWfygnryb2fTF9Z6QkdVX8/JjmC2hR/U47VjGPg=; b=TsXe9Y8VSNTiPHSRWXi4quznwc
	hb2+tYeeuOA6hjFsEqkf1pg0QcpyNcnajo5Yac7iD7aWFQRXr19JLzOnrLTPAHSP2+CfNHCcXNoeX
	raKBhoeG2e0H+ewCDViTMm4IrZSJtOej4MjkPGRGa7SfXnq6dDEWG0gedvHh2/3j7cXenpCLq70Ns
	J47CVGqj56HXTmSQ9PIzBUniFltldAjmjvhMn8Swbn9bRMXwLx/Cc2V+PMNZ/H/K70H4WXJ0YOP9h
	pJTRo+kwyhlzrwXcOEenZ+XWttE2c799q8fWfzf/O9VQ3R6L9pTK4FQwS50M6QXswNgKN762ZPy+T
	bHW98fNQ==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 1579567540@qq.com
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Cunhao Lu <1579567540@qq.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: thermal: rockchip: Add RK3572
Date: Mon, 07 Dec 2026 22:58:43 +0100
Message-ID: <Lu3nTtw6S8aj8gvZxvt2kg@sntech.de>
In-Reply-To: <20261203-add-board-ok3572-c-thermal-v2-1-2f1032e09890@qq.com>
References: <20261203-add-board-ok3572-c-thermal-v2-0-2f1032e09890@qq.com>
 <20261203-add-board-ok3572-c-thermal-v2-1-2f1032e09890@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_135852_770625_B7F78717 
X-CRM114-Status: UNSURE (   6.34  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Donnerstag, 3. Dezember 2026, 08:10:26 Mitteleurop=C3=A4ische Normalzeit=
 schrieb Cunhao Lu via B4 Relay:
> From: Cunhao Lu <1579567540@qq.com>
>=20
> Document the rockchip,rk3572-tsadc compatible and include RK3572 among
> the TSADC variants that allow per-sensor child nodes.
>=20
> Signed-off-by: Cunhao Lu <1579567540@qq.com>
> Acked-by: Rob Herring (Arm) <robh@kernel.org>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>



