Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7CD7606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 09:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=poOcr3bD;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=sj2skZtc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E4IVk/gcC26JHQk/+5GOLM/MlLCc5DA6auvdWMtnZ2U=; b=poOcr3bDOkWNzP5+Kr3gjoBA3E
	N1Kjgg++VKO+FWY/gASUiYIIm0sxjShPxzziaWQB+9miTXzlyrwMCBcaOT6eH7Ox8FjpYyTsvEzXl
	AP9WYGDNwTXIZn5VQjqy70aQ0zRl6x7yJ3v9HiCRC1pFNpEAHj+7A2uL0VXE6/4ojs/WP5w/EizSV
	r9BoBMM2nGNHeLA/RxAmT3l+zSFtsQLOMy/35h+UetYpLf9LKN9s5Z6S+Ao9PeGWXS83Z+70Zr04E
	6Bl3gVooY19plK3NaeJhnazQvQjeXlUHGmbkuqJryjrEw7XKzcxIgU1mAQcq4X///BhI63Z3v9SNp
	k6tYR3cQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfviy-0000000AAeM-2pYe;
	Tue, 22 Dec 2026 09:00:00 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfviv-0000000AAd5-2myl;
	Tue, 22 Dec 2026 08:59:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=E4IVk/gcC26JHQk/+5GOLM/MlLCc5DA6auvdWMtnZ2U=; b=sj2skZtckZL47oyGE64wsbONJ7
	dvPO3Tk4sxDUmWfib2lAmA11K9yTuVMNwRZiy3rEQDR0yqJG8X0fZD78qEbtkqnI4OmSrFCiGDfVj
	ZelGgN2i/fwTDm4yM9gSwYRvIHaYdRK0a4D1l/HvnNiz+N7HdKzuqpqOSOUVMlRazqfsIycKhA4xe
	BTBXgy4TxPG85j1dITi4AQGT1RZubOG+vosxX/AvaWxWPekyUw9Q7LBSMHWNoVXpnQzVfT7Xd5n2V
	BQPcXwbgFnDYBazu8axAh287IfEkbElY/cVOU/dzwf9rJHOJ2iyBG5JVR7tjymZ3XEhXIXJ766zX7
	uYarySfw==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: ulfh@kernel.org, Jiaxing Hu <gahing@gahingwoo.com>
Cc: sebastian.reichel@collabora.com, shawn.lin@rock-chips.com,
 finley.xiao@rock-chips.com, zhangqing@rock-chips.com,
 linux-pm@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] pmdomain: rockchip: do not restore QoS that was never saved
Date: Tue, 22 Dec 2026 09:59:46 +0100
Message-ID: <_4pQdtx-S2GLG5gVJOU-7w@sntech.de>
In-Reply-To: <20261222064201.2832725-1-gahing@gahingwoo.com>
References: <20261222064201.2832725-1-gahing@gahingwoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_005957_758417_B46666D3 
X-CRM114-Status: GOOD (  11.55  )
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Dienstag, 22. Dezember 2026, 07:42:01 Mitteleurop=C3=A4ische Normalzeit =
schrieb Jiaxing Hu:
> rockchip_pmu_restore_qos() writes back what rockchip_pmu_save_qos() read
> on the last power-off. A domain that was off when it was registered has
> not been powered off by the driver yet, so on its first power-on the
> restore writes the zeroed save array over the QoS reset values.
>=20
> On RK3576 this is the GPU on every boot. Read back after the restore, its
> QoS is all zeros; with this patch it keeps the values it powers up with,
> priority 0x101, mode 3, bandwidth 0x80 and saturation 8.
>=20
> Only restore after a save, with an is_qos_saved flag as in Rockchip's
> own driver.
>=20
> Fixes: 074c6a422d86 ("soc: rockchip: power-domain: support qos save and r=
estore")
> Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
> Reviewed-by: Shawn Lin <shawn.lin@rock-chips.com>
> Reviewed-by: Finley Xiao <finley.xiao@rock-chips.com>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>




