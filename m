Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C34606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 02:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JFJo61hD;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dy7/t0AV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ua94/ocOBXGY6NoAaDxC2dN8EumS24/XlAjR30yWkBs=; b=JFJo61hDgVpLxEi8Pgh/WWKDAR
	zImXcticoopMQVrNvyNqhT4okWSjQJM5TNr/rYKXact2aiT7r3yYZNFnQoA2C9X0OpJnkqw2NKO2G
	AkJ33siDqGA5PHNJQKzkBzKXyWIE6u3B3EQ9d6xrsIuOaQa1kaK4UqUt4QnQ8t3eSjB/RSfHR9m4G
	uKyWmzttlCrGstwyMcre/IqV7oVtwsyuygSl62G+cfeCU247+9RTwLhqUnfweI0lB4mlb+/X/xohG
	qmJgoMwuQzgY84Mata9mq5dxQDeZCK+XZf8H8wo6oMVlkK5RWkiKkqoRvIaBhGzYcBcVOsUlNuryc
	cohmZLKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqj0-0000000H8CO-2dTZ;
	Fri, 11 Dec 2026 02:51:10 +0000
Received: from mail-qk1-x746.google.com ([2607:f8b0:4864:20::746])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqix-0000000H8Bt-3kUl
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 02:51:09 +0000
Received: by mail-qk1-x746.google.com with SMTP id af79cd13be357-93f5844cb60so43727485a.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:51:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796957466; x=1797562266; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ua94/ocOBXGY6NoAaDxC2dN8EumS24/XlAjR30yWkBs=;
        b=dy7/t0AVVnPsqBdZ9373rJnHuL5TfsRHTRmoFYtaPxoVBrggQ2DS8QzodzsThD8IXJ
         Dyb2qYCuN4vEhgantsP3k0ljcTilLztJ7+YJd7le0bayEB66I0JcUjBGNcRWNJgr6UeX
         dMUBfoHvpwZGwnY+LN9t8XfhSI/GDC7YSKwNZplwXXDgNPJU0okdyLdsdmFK8jhm+7zt
         dpVRQ7Ir+MMmPRt93MJufed0Vrf0gkQShIep0lNq1gjeAbcMgnO+6Z5g2fYa5sAqoL50
         0c1fOv0Rm1KoyXtJFBGdEpjZ15K4n6g+sIgCagIyJuWwl04cE3mZGCHBqz/bd2D5Tyll
         /2gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957466; x=1797562266;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ua94/ocOBXGY6NoAaDxC2dN8EumS24/XlAjR30yWkBs=;
        b=bVsMSs8G/Vht5yRuVu3HeYbh7lTaM18dxDzTu4GsYIFkNtFkXw/BvSqoIjDq//nGoz
         s/Cqj4zJbZlAAfLkuqo1D0Yn+2Xt7ttXTDzOXuvt5cQIRF4lzT5sJNyWb/wsbu8mLf3v
         mfoNicd6llCcnMvQFXvb93P/stoZkt9Nfl20EXSKil2JofkRbeWrIdiLn5AK2hqNcSn7
         +qdnljSPGv8Xw5h2NICUOieNTEQRGgwLfkzi6anTiBFH2Yz4iNtiLoak4PN6Wh6a8olp
         vksfmNoKXIpjhboPLt/U0gCvqaMGPM0wKodD4QRtK7x0t/QLPsG9oV4h4TKFzbo7jfr8
         EEjA==
X-Forwarded-Encrypted: i=1; AL+hErFDgIs85BoCVUDbzEBRespx7DXNX9j3lmQVjeCxmm+isrO2usduvujvDa3BisbxEvbTKg259o7iSrErs48L1JlO@lists.infradead.org
X-Gm-Message-State: APuU4Z+fxcH15Gif+YVy6l21u9y84z73T6AhMFiDa2QlBd1RTvn3R5g3
	cYxlhqA8m6rwxntrTWccdksP6ZEuYKKtAVPDc9QwVHQHcV72Dxy/myZZ8NE9gD6TCSpRT0nCB0e
	i5pE4lZXjTQ==
X-Received: from qknpe27.prod.google.com ([2002:a05:620a:851b:b0:94a:746c:276b])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:1a28:b0:94a:68ac:6232
 with SMTP id af79cd13be357-94aec738ff3mr7464885a.1.1796957465711; Thu, 10 Dec
 2026 18:51:05 -0800 (PST)
Date: Thu, 10 Dec 2026 21:51:05 -0500
In-Reply-To: <axRK7-_y0UmjBOHL@lore-desk>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261204-stmmac-rx-mb-v14-2-5506796fd39e@oss.qualcomm.com>
 <179646788129.3146.10432733850677593398@kernel.org> <axP6DyBA-92gZtO9@lore-desk>
 <axRK7-_y0UmjBOHL@lore-desk>
Message-ID: <willemb.2a2b2b6b252@google.com>
Subject: Re: [PATCH net-next v14 2/5] net: stmmac: remove software VLAN tag stripping
From: Willem de Bruijn <willemb@google.com>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>, netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, ast@kernel.org, 
	daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com, 
	sdf@fomichev.me, Jose.Abreu@synopsys.com, boon.leong.ong@intel.com, 
	horms@kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	matthew.gerlach@altera.com, boon.khai.ng@altera.com, linux@armlinux.org.uk, 
	willemb@google.com, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org, nb@tipi-net.de
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_185107_953835_E0C205A8 
X-CRM114-Status: GOOD (  43.83  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-19.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lorenzo Bianconi wrote:
> On Dec 05, Lorenzo Bianconi wrote:
> > On Dec 05, netdev-bot+sashiko@kernel.org wrote:
> > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > issue(s) to consider.
> > >=20
> > > Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
> > >=20
> > > If you believe none of the issues are legitimate, please reply to eac=
h
> > > issue of Medium severity or higher and explain why the AI is wrong.
> > > If any of them are legitimate and you plan to respin, please let patc=
hwork
> > > know by including "pw-bot: cr" as a separate line at the end of your =
reply
> > > (one such reply per series is enough).
> > >=20
> > > - [Medium] With this patch, the PHY is allowed to stop RXC in LPI on
> > >   dwmac100/dwmac1000 and on DWXLGMAC builds that have no vlhash/vlins=
.
> > >=20
> > > --
> > >=20
> > > net: stmmac: remove software VLAN tag stripping
> > >=20
> > > This removes the software VLAN stripping fallback in stmmac_rx_vlan()=
.
> > > stmmac_has_ip_ethertype() is reworked so it still recognises IPv4/IPv=
6
> > > behind a single in-payload C-tag on RX. NETIF_F_HW_VLAN_CTAG_RX and
> > > NETIF_F_HW_VLAN_STAG_RX are now advertised only on cores that actuall=
y
> > > provide hardware RX VLAN offload.
> > >=20
> > > > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/dr=
ivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > > index b3524d46863da..c429cb9e1ccbe 100644
> > > > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > >=20
> > > [ ... ]
> > >=20
> > > > @@ -8282,15 +8255,15 @@ static int __stmmac_dvr_probe(struct device=
 *device,
> > > >  	ndev->features |=3D ndev->hw_features | NETIF_F_HIGHDMA;
> > > >  	ndev->watchdog_timeo =3D msecs_to_jiffies(watchdog);
> > > >  #ifdef STMMAC_VLAN_TAG_USED
> > > > -	/* Both mac100 and gmac support receive VLAN tag detection */
> > > > -	ndev->features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > > > -	if (priv->plat->core_type =3D=3D DWMAC_CORE_XGMAC)
> > > > -		ndev->features |=3D NETIF_F_HW_VLAN_STAG_RX;
> > > > -
> > > > -	if (dwmac_is_xmac(priv->plat->core_type)) {
> > > > +	if (stmmac_rx_8021q_offload(priv)) {
> > > > +		ndev->features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > > >  		ndev->hw_features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > > >  		priv->hw->hw_vlan_en =3D true;
> > > >  	}
> > > > +
> > > > +	if (stmmac_rx_8021ad_offload(priv))
> > > > +		ndev->features |=3D NETIF_F_HW_VLAN_STAG_RX;
> > > > +
> > >=20
> > > [Severity: Medium]
> > > Can this change let the PHY stop RXC in LPI on cores where it never c=
ould
> > > before, with CONFIG_VLAN_8021Q=3Dy?
> > >=20
> > > Before this patch, NETIF_F_HW_VLAN_CTAG_RX was set on every core. Now
> > > dwmac100/dwmac1000 have no .vlan ops, and dwxlgmac2_vlan_ops has no
> > > .rx_hw_vlan. On those cores without vlhash/vlins, NETIF_F_VLAN_FEATUR=
ES
> > > is therefore empty by the time stmmac_phylink_setup() runs:
> > >=20
> > > stmmac_phylink_setup() {
> > >     ...
> > > 	if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI) &&
> > > 	    !(priv->dev->features & NETIF_F_VLAN_FEATURES))
> > > 		config->eee_rx_clk_stop_enable =3D true;
> > >     ...
> > > }
> > >=20
> > > Because of that, RX clock stop is now on by default for dwmac1000 wit=
h EEE
> > > and for DWXLGMAC without vlhash/vlins.
> > >=20
> > > stmmac_set_rx_mode() still writes the MAC address, hash and frame fil=
ter
> > > registers through stmmac_set_filter() with BH disabled. It does not c=
all
> > > phylink_rx_clk_stop_block():
> > >=20
> > >  *  FIXME: This may need RXC to be running, but it may be called with=
 BH
> > >  *  disabled, which means we can't call phylink_rx_clk_stop*().
> > >  */
> > > static void stmmac_set_rx_mode(struct net_device *dev)
> > >=20
> > > If a multicast join, unicast address change or promisc toggle arrives
> > > while the link is idle in LPI and RXC is stopped, can the hardware fi=
lter
> > > end up out of sync with the software lists? One example is a missed I=
Pv6
> > > solicited-node multicast address, which would break ND until the next
> > > set_rx_mode call.
> > >=20
> > > The commit message acknowledges this window and says a dedicated
> > > follow-up will fix it. That follow-up does not seem to be part of thi=
s
> > > series. At the last commit of the series ("net: stmmac: rework stmmac=
_rx
> > > to support XDP rx multi-buff"), stmmac_phylink_setup() still uses the
> > > same NETIF_F_VLAN_FEATURES gate.
> > >=20
> > > The patch also carries "Fixes: 534df0c1724b", so stable could pick it=
 up
> > > without the decoupling change. Could eee_rx_clk_stop_enable be decoup=
led
> > > from NETIF_F_VLAN_FEATURES before this patch, or in the same series?
> >=20
> > As previously pointed out this issue is not introduced by this patch
> > (CONFIG_VLAN_8021Q=3Dn) so I think it should be fixed with a dedicated =
patch.
>=20
> I posted a dedicated fix for this issue here:
> https://lore.kernel.org/netdev/20261205-stmmac-keep-rxc-running-v1-1-35f8=
cb71cb98@oss.qualcomm.com/T/#u

On standard kernels where CONFIG_VLAN_8021Q=3Dy or =3Dm (STMMAC_VLAN_TAG_US=
ED
defined in common.h:20-21), __stmmac_dvr_probe() previously set
NETIF_F_HW_VLAN_CTAG_RX unconditionally on every core. Because
NETIF_F_VLAN_FEATURES includes NETIF_F_HW_VLAN_CTAG_RX, stmmac_phylink_setu=
p()
(stmmac_main.c:1424-1426) kept config->eee_rx_clk_stop_enable =3D=3D false =
on all
cores.

With this patch, DWMAC_CORE_GMAC (dwmac1000: hwif.c has .vlan =3D NULL,
dwmac1000_dma.c supports dma_cap->eee at line 237, and neither vlhash nor
vlins is ever set on dwmac1000) and DWXLGMAC without vlhash/vlins
(dwxlgmac2_vlan_ops has no .rx_hw_vlan) now have an empty
NETIF_F_VLAN_FEATURES mask even under CONFIG_VLAN_8021Q=3Dy/m. This patch
therefore actively flips eee_rx_clk_stop_enable from false to true by defau=
lt
on those platforms.

Patch 1/5 in this very series exists because Patch 2/5 newly exposes RXC
clock-stop failures on default configs, yet stmmac_set_rx_mode() (running i=
n
BH-disabled context without phylink_rx_clk_stop_block()) is left broken unt=
il
a separate, unmerged follow-up. The linked 2026-12-05 patch was superseded =
by
PW #1234181 ("net: stmmac: preliminary RXC gating fixes", still new/unmerge=
d
on net-next), which converts to ndo_set_rx_mode_async() and wraps VLAN ops =
but
still leaves EST/PTP unaddressed and does not decouple eee_rx_clk_stop_enab=
le
from NETIF_F_VLAN_FEATURES.

Additionally, carrying "Fixes: 534df0c1724b" invites stable backports of th=
is
commit without PW #1234181, which would regress default CONFIG_VLAN_8021Q=
=3Dy/m
kernels on stable branches as well. Either land/order the RXC gating fix
(PW #1234181 or decoupling eee_rx_clk_stop_enable) before this patch and ke=
ep
the Fixes: backport safe, or avoid enabling eee_rx_clk_stop_enable until th=
e
atomic register accesses are fixed.

(^ bot analysis, obv.)

