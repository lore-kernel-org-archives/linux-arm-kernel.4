Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0015F606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lXhH5I76;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=wVOMpwCZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5ZTqpyp51C6StdQ5suKO/EYoZtMvO8jJlQ052Xo+2P0=; b=lXhH5I769VvKGymvPIYY5F7yZE
	w5vS97NjBUTYE2agSQC5yIhO6hSIll/xEOll5+jFHyd3TNsMacX8KTgzuRh2jJvJ0mENRyLVrWSL4
	jKsCjsdNB3P9yfB1wtYpcVX6CXll3L2/GyP7W8mpIACEiky7ClAqNHlJ1RmpHX7vVOHlrRksKUJTS
	x6LjXyDkNPyJ3t/S3du2xcp7s14g01VBgUyPpYikDqFk0pRUKB66BK0tOyiUh6CbGcmRgCtiLhbt1
	ERp1u9aRX8ZM2ljM8+KL+OJf0ex0yQsJIsjc20RaKwc9wE2QXq5RKVFr9joyJ0G3zkrpWFpJzLw4d
	2DoGoHkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavjb-00000009AIY-0AO6;
	Tue, 08 Dec 2026 13:59:59 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavjZ-00000009AHL-0zau;
	Tue, 08 Dec 2026 13:59:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=5ZTqpyp51C6StdQ5suKO/EYoZtMvO8jJlQ052Xo+2P0=; b=wVOMpwCZtVzoyYxMuCZ5IHe3yB
	EIZXdjy6fB7byyZJcm3UmMiHc8LmVKcmh+J3sb2ca6TgxE7mb6jM1YreMFFRD33/M5O7nN+e6sa/0
	MeZHQ3VH0YVip4eMihFFl5ci9DWinwKw8D3WTaBT6W2DASA5tR1jqR1NV0ZZb5wvFb6ZHk7yJ4qRC
	PoIJjj8zpO5cEAzQrhq5W6VcyrymvLCgEK2AEfntildqedh+lyeVBY1P1LFE8D4m2rZ5N3DoLvd3U
	1SttbE/MyFfb63N9FRy/qqlif48DllBwg02OHFn6LPTQyp2g7Vz1ACt8KW7HHwJUUjKvVwqgV5+43
	/HDS9hhw==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: tomeu@tomeuvizoso.net, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, robin.murphy@arm.com,
 p.zabel@pengutronix.de, ogabbay@kernel.org, zhangqing@rock-chips.com,
 Jiaxing Hu <gahing@gahingwoo.com>
Cc: ddrake@baylibre.com, royalnet026@gmail.com, sidong.yang@furiosa.ai,
 ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com,
 sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com,
 shawn.lin@rock-chips.com, finley.xiao@rock-chips.com,
 diederik@cknow-tech.com, alchark@flipper.net, leonard@lausen.nl,
 vlwwwwww@gmail.com, jeff.hugo@oss.qualcomm.com,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 iommu@lists.linux.dev, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v18 3/8] dt-bindings: iommu: rockchip: describe the RK3576 NPU MMU
Date: Tue, 08 Dec 2026 14:59:25 +0100
Message-ID: <aR3EEzopQRWU_vwFSHrqIg@sntech.de>
In-Reply-To: <f44a5cb03bf1ac543d35ff30a8411d1ee95525c3.1795478392.git.gahing@gahingwoo.com>
References: <cover.1795478392.git.gahing@gahingwoo.com>
 <f44a5cb03bf1ac543d35ff30a8411d1ee95525c3.1795478392.git.gahing@gahingwoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_055957_273282_22DD3C65 
X-CRM114-Status: UNSURE (   8.87  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Dienstag, 24. November 2026, 01:01:38 Mitteleurop=C3=A4ische Normalzeit =
schrieb Jiaxing Hu:
> The RK3576 NPU IOMMU is compatible with rk3568-iommu but needs four
> clocks: aclk, iface and the two CBUF clocks. Without any one of them the
> IOMMU reset fails and the NPU does not probe.
>=20
> Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> ---
>  .../bindings/iommu/rockchip,iommu.yaml        | 26 +++++++++++++++++++
>  1 file changed, 26 insertions(+)

I think you might want to send this separately to the iommu maintainers,
because I don't think they'll find this one patch easily in the big series.


Heiko



