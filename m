Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EC9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tfDcEcJf;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=D81R4qmC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2xUmAwNjHfmkK5xiTpbqcS7CG9AshPa1RO12miNDs+8=; b=tfDcEcJfpZ612Tc6/7q5MKfcbQ
	rFsJQcpKfyL+upUAT/rFJ+YU8kna03+pC2zmuvFHiCH8F1/FhYIYTv2ZXy3OV3PzyrmxQfVIMEHvA
	ZaObWvTncnRmCVQ6vk6dJvJavgtr6TnfICZ0WQGz2Z3rNswlwM2iFTBb3R9pKfLKrbx7ZK69JX60Z
	AEd45/gB08t4zSg8sRD5lJmRRjIshYoqcpF3K3JC3kMKG000ZAkrKLjDzjAMOGajHLUfnZmcylfLK
	B02m0tBfCaVcx4r8K1aMvrg2creVTyNfDR3+jTZ5ime+Tb40roDsCb3ENLn5SRwpYmk80xTZH45qU
	wD4+B4zQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagZF-00000007WX3-1JuZ;
	Mon, 07 Dec 2026 21:48:17 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagZ4-00000007WOG-3Va8;
	Mon, 07 Dec 2026 21:48:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=2xUmAwNjHfmkK5xiTpbqcS7CG9AshPa1RO12miNDs+8=; b=D81R4qmCiPbsnatWmLbvWD7v1z
	ogYjSftLXJ/P/+xQ3vI4yCfbv2IIwpRWsEpQ6SZMs5c8726+dMKb7bgoKPn0g5HNv4o12n/mMk5hY
	G65PIrbffNXB9tJ+nNDO1idOZ+VCtWIVd77+GXxICIHZFZKFI1/WasW9JJ8Em9m6xAuAcZf6u84I3
	OUOiNyO6hAqC6dNmyYacznRskWOSah4RdZkmE2mZAokh7Pxaa2LlKUeR2PY55/yDhMiTeTyqeUQv/
	glx6ETcastVS0Ru4GuIyeVBBKP62mq74V0WOMzokyJPLTGb6lhZ38O7GI6EEmCjreWyVaCDYKRebT
	12Ck/StA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
 "Rafael J . Wysocki" <rafael@kernel.org>,
 Christopher Hoover <ch@murgatroid.com>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, Christopher Hoover <ch@murgatroid.com>
Subject: Re: [PATCH 1/4] dt-bindings: rockchip-thermal: Add RK3308 compatible
Date: Mon, 07 Dec 2026 22:48:00 +0100
Message-ID: <2F69UdpSRsKrUL-DAcDrYQ@sntech.de>
In-Reply-To: <20261130060147.4048953-2-ch@murgatroid.com>
References: <20261130060147.4048953-1-ch@murgatroid.com>
 <20261130060147.4048953-2-ch@murgatroid.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_134806_896449_3984A377 
X-CRM114-Status: UNSURE (   6.94  )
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

Am Montag, 30. November 2026, 07:01:44 Mitteleurop=C3=A4ische Normalzeit sc=
hrieb Christopher Hoover:
> The RK3308 has a TSADC with two channels, compatible with the RK3328
> TSADC apart from the channel count.  It needs no GRF.
>=20
> Add the rockchip,rk3308-tsadc compatible.
>=20
> Signed-off-by: Christopher Hoover <ch@murgatroid.com>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>



