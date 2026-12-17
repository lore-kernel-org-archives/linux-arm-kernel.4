Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C6A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UFecP9XD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5vXpei8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wyiLpfOuQdTTv0854/IaPPmNntUxGpIB1p24LrcRPvQ=; b=UFecP9XDHKMj3fvyXtfOG5idp1
	uw7YsrUyDAupqy/T0XDZL8ZJNxUioY1plfWCiV9CqW3bj/MtcKNiuoQCHtlj0/ltFMKA3PX0Q8Ja8
	R+O4CuBLwpy8iq5yVcaMU4OD8izm/T8UQaeynL4IxmEuGKnqgMVuTp+Pnr8WmHU18w5p2k5pU2NVp
	OmnCPQe/NAr/sE3WLUGnpiLrr7nbpu1Q45LtCuPEl/J1MgvbybQ+x7LLEKp3XhS7Nc0alPwhBHadI
	uZYrTEWqTj12L08aXh//txM8mJTgrKRMcmsZSb2mF8hZLuyh1aexUOxIpAMsydCzLZ/6rF82Zr2UV
	+W5uEoQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Vu-0000000GORC-11jh;
	Thu, 17 Dec 2026 10:15:06 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Vs-0000000GOQx-34U4
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:15:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C73AE6180A
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:15:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E9C21F01567
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:15:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502503;
	bh=wyiLpfOuQdTTv0854/IaPPmNntUxGpIB1p24LrcRPvQ=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=N5vXpei8SuhuSQE97DO7SXCg9HB2Z4K20Jz4364nr7AfPfcUpVhGzOMf5loG3jy6e
	 +KRM7YQHvwe9dUBDS+mucp0aEUoQ0lZ3Gb6Zh1TvSlOmZw66Yj4Zi5kbI2MhVRUrJd
	 oKjSyGJTHoEQjoLgyDrtaUyvEmE7jF+Zrcoo0aiDnPeLLLj88ZA9671C11+Jd/mpdz
	 0iodI8WsvDWs9v1ihQUqYlky4Gcr0u9wo2hSJWGgR2RDGSzLQ2y4BBuAh7eCUuBOwl
	 LKY6eYgfh0JQrkUjedCKullxsk/FQ+R/4js/ojYfTF5L2F6s11tNsNLxju9E8Hh1Hv
	 aKl4zU+BIu0Nw==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so409836e87.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 02:15:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGgS/Zuj+RUHojh0gP8eLrOqi2SPYyAssjEBgyYLmRCfA/GLMY1l/lIpchCKY6ZrJGHJdtd3uHZvdJvOkqWQvdK@lists.infradead.org
X-Gm-Message-State: AB4q+uEf4vqWfI9nMrTHtFM8GjM6VxrpBMfdi5X/z0g8I3D9fJ2cGWM7
	tZhT/zlyEDTp7dSFKmKdnwPKyPj6UvSgWh2XHC9gElhDU6LNB+dC7ZC+iTtAQMPt5B9LHWPsTok
	I02cE5t07Pbdn1X7QQfPMlPk37O/20uM=
X-Received: by 2002:a05:6512:1584:b0:5bf:b74b:3fb8 with SMTP id
 2adb3069b0e04-5c55aefc2dbmr350284e87.22.1797502501885; Thu, 17 Dec 2026
 02:15:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213112607.477267-2-wens@kernel.org> <179744560788.3136.5042029879660244897@kernel.org>
 <CAGb2v66XN8R=5k+Xnk3SA_2D_v1RWfX+wmg9rGBVWs0soMKPYg@mail.gmail.com>
In-Reply-To: <CAGb2v66XN8R=5k+Xnk3SA_2D_v1RWfX+wmg9rGBVWs0soMKPYg@mail.gmail.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 17 Dec 2026 18:14:46 +0800
X-Gmail-Original-Message-ID: <CAGb2v65UE+xvSv4=9qt=NTKBg-ism2SVsCFcsrvAKfK4Cxi0+Q@mail.gmail.com>
X-Gm-Features: Aa3M54pnwCvyK31P_CYSA_ll5UOi5kbW1w6RUb6kIiUREg4KZnkQC9MmkRJ2gdY
Message-ID: <CAGb2v65UE+xvSv4=9qt=NTKBg-ism2SVsCFcsrvAKfK4Cxi0+Q@mail.gmail.com>
Subject: Re: [PATCH net v2 1/2] net: stmmac: align BUF_SIZE_2KiB to 16 bytes
 within 11-bit descriptor field
To: netdev-bot+sashiko@kernel.org, maxime.chevallier@bootlin.com, 
	lorenzo.bianconi@oss.qualcomm.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com, 
	kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, aiyengar1990@gmail.com, 
	david.laight.linux@gmail.com, james.hilliard1@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: wens@kernel.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, Dec 17, 2026 at 4:19=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> wrot=
e:
>
> On Thu, Dec 17, 2026 at 2:26=E2=80=AFAM <netdev-bot+sashiko@kernel.org> w=
rote:
> >
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issue(s) to consider.
> >
> > Critical: 0 =C2=B7 High: 0 (1) =C2=B7 Medium: 1 =C2=B7 Low: 1
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >
> > - [Medium] For normal descriptors, the patch hard-caps the RX buffer at
> >   2032 bytes but leaves the MTU limits as they were.
>
> This is covered by Arun's patch "net: stmmac: Limit the MTU of normal
> descriptors to one RX buffer", but it targets net-next and has changes
> request.
>
> Either way RX MTU > 2040 or 2044 is already broken due to size
> alignment issues, as mentioned in the commit message.
>
> > - [Low] Lowering the shared BUF_SIZE_2KiB constant from 2048 to 2032
> >   (common.h:526) also changes RX buffer sizing on enhanced-descriptor,=
=E2=80=A6
>
> Functionality is not affected, but memory usage is. I think a follow
> up patch excluding stmmac_get_bfsize() use from normal descriptors and
> then cleaning up the buffer size macros would make this cleaner.

Actually, I think I can limit the changes to normal descriptor setup,
use a new macro name for the RX descriptor buffer size limit and not
touch BUF_SIZE_2KiB. That might be less confusing.

Maxime and Lorenzo you both already gave your Reviewed-bys, so I'd like
to know which way you prefer.


Thanks
ChenYu

> > Pre-existing issues:
> > - [High] This problem wasn't introduced by this patch, but the patch
> >   edits the affected function and leaves it broken.
>
> This is fixed by Arun's patch "net: stmmac: Drop TX buffers too long for
> normal descriptors":
> https://lore.kernel.org/r/20261128-stmmac-ndesc-tx-len-v1-1-69f737224dc0@=
gmail.com
>
> > --
> >
> > net: stmmac: align BUF_SIZE_2KiB to 16 bytes within 11-bit descriptor f=
ield
> >
> > This patch lowers BUF_SIZE_2KiB from 2048 to 2032 so it fits the 11-bit
> > normal descriptor size field and is aligned to the DMA bus width. It dr=
ops
> > the "- 1" workaround and the RBS2 programming for normal RX descriptors=
, and
> > caps dma_buf_sz at BUF_SIZE_2KiB for normal descriptors. The normal
> > descriptor TX ring split stays at 2047.
> >
> > > diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/n=
et/ethernet/stmicro/stmmac/common.h
> > > index a972bee66504b..aa0f6c1f4bfb8 100644
> > > --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> > > +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> > > @@ -523,7 +523,7 @@ struct dma_features {
> > >  #define BUF_SIZE_16KiB 16368
> > >  #define BUF_SIZE_8KiB 8188
> > >  #define BUF_SIZE_4KiB 4096
> > > -#define BUF_SIZE_2KiB 2048
> > > +#define BUF_SIZE_2KiB 2032
> >
> > [Severity: Low]
> > Does lowering the shared constant also change RX buffer sizing on enhan=
ced
> > descriptor, GMAC4 and XGMAC cores?
> >
> > Those cores still go through stmmac_set_bfsize() in the else branch of
> > stmmac_setup_dma_desc():
> >
> >         else if (len > BUF_SIZE_2KiB)
> >                 ret =3D BUF_SIZE_4KiB;
> >         else if (len > DEFAULT_BUFSIZE)
> >                 ret =3D BUF_SIZE_2KiB;
> >
> > For len 2033..2048 (MTU 2007..2022), they now get dma_buf_sz =3D 4096 i=
nstead
> > of 2048. Then __alloc_dma_rx_desc_resources() computes:
> >
> >         dma_buf_sz_pad =3D stmmac_rx_offset(priv) + dma_conf->dma_buf_s=
z +
> >                          SKB_DATA_ALIGN(sizeof(struct skb_shared_info))=
;
> >         num_pages =3D DIV_ROUND_UP(dma_buf_sz_pad, PAGE_SIZE);
> >
> > With 4K pages that goes from one page to two, and the page_pool switche=
s to
> > order-1 allocations.
> >
> > 2048 is already a multiple of 4, 8 and 16, and it fits the enhanced, GM=
AC4
> > and XGMAC size fields. The commit message says:
> >
> >   Because stmmac_set_bfsize() is shared across all cores (including 64-
> >   and 128-bit DMA cores), BUF_SIZE_2KiB must be 16-byte aligned just li=
ke
> >   DEFAULT_BUFSIZE (1536), BUF_SIZE_4KiB (4096), and BUF_SIZE_16KiB
> >   (16368).
> >
> > but 2048 already meets that requirement. Only the 11-bit normal descrip=
tor
> > field needs a smaller value.
> >
> > The patch already adds a normal-descriptor-only branch in
> > stmmac_setup_dma_desc() and a cap in ndesc_init_rx_desc(). Could the 20=
32
> > limit stay local to normal descriptors? If not, could the commit messag=
e
> > mention the change for the other cores?
> >
> > > diff --git a/drivers/net/ethernet/stmicro/stmmac/descs_com.h b/driver=
s/net/ethernet/stmicro/stmmac/descs_com.h
> > > index 9d1a94a4fa49c..9ac37f53d556f 100644
> > > --- a/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> > > +++ b/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> >
> > [ ... ]
> >
> > > @@ -80,7 +72,7 @@ static inline void ndesc_end_tx_desc_on_ring(struct=
 dma_desc *p, int end)
> > >  /* The maximum buffer 1 size is 2KiB - 1, limited by the mask width =
*/
> > >  static inline void norm_set_tx_desc_len_on_ring(struct dma_desc *p, =
int len)
> > >  {
> > > -     unsigned int buffer1_max_length =3D BUF_SIZE_2KiB - 1;
> > > +     unsigned int buffer1_max_length =3D FIELD_MAX(TDES1_BUFFER1_SIZ=
E_MASK);
> > >
> > >       if (unlikely(len > buffer1_max_length)) {
> > >               p->des1 |=3D cpu_to_le32(FIELD_PREP(TDES1_BUFFER2_SIZE_=
MASK,
> >
> > [Severity: High]
> > This isn't a bug introduced by this patch, but this function is being
> > modified here. Can a normal descriptor TX buffer longer than 2047 bytes
> > reach this split without a valid TDES3?
> >
> > stmmac_xmit() only checks for jumbo frames on enhanced descriptors:
> >
> >         if (enh_desc)
> >                 is_jumbo =3D stmmac_is_jumbo_frm(priv, skb->len, enh_de=
sc);
> >
> > So the normal descriptor jumbo handling in chain_mode.c and ring_mode.c=
 is
> > never reached, even though it holds the TX-side BUF_SIZE_2KiB users. Th=
e
> > non-jumbo head and fragment paths only set des2 with
> > stmmac_set_desc_addr(). They then pass nopaged_len or the fragment size=
,
> > which can be above 2047, to stmmac_prepare_tx_desc().
> >
> > In ring mode, ndesc_prepare_tx_desc()->norm_set_tx_desc_len_on_ring()
> > programs TBS1 =3D 2047 and TBS2 =3D len - 2047. ndesc_ops has no
> > set_sec_addr(), and ring_mode.c jumbo_frm() is the only TX writer of de=
s3.
> > TDES3 therefore stays 0, or whatever clean_desc3() left there.
> >
> > Would the MAC then fetch len - 2047 bytes from a bus address the driver=
 never
> > mapped and send them on the wire? With an IOMMU, would it fault instead=
?
> >
> > In chain mode, norm_set_tx_desc_len_on_chain() does:
> >
> >         p->des1 |=3D cpu_to_le32(len & TDES1_BUFFER1_SIZE_MASK);
> >
> > A 2048 byte buffer is therefore programmed as 0 bytes, and 2049..4095 b=
ytes
> > wrap modulo 2048.
> >
> > The MTU path does not seem to prevent this. Normal descriptor cores get
> > max_mtu =3D SKB_MAX_HEAD(NET_SKB_PAD + NET_IP_ALIGN), around 3.7K with =
4K
> > pages. stmmac_change_mtu() only checks txfifosz and BUF_SIZE_16KiB. Wit=
h an
> > MTU above about 2033, an ordinary UDP send can build a linear skb head
> > larger than 2047 bytes.
> >
> > This looks like the TX counterpart of the RBS2-without-RDES3 problem th=
at
> > this patch removes from ndesc_rx_set_on_ring(). The v2 changelog also
> > mentions TX spilling into an uninitialized TDES3.
> >
> > Would one of these options work?
> >
> > - program TDES3 =3D des2 + 2047 in ring mode
> > - send normal descriptor TX through a working split path
> > - cap max_mtu for normal descriptors so TX buffers cannot exceed 2047 b=
ytes
> >
> > The follow-up commit "net: stmmac: align BUF_SIZE_8KiB to 16 bytes with=
in
> > 13-bit descriptor field" does not change this, so it is still present a=
fter
> > that commit.
> >
> > [ ... ]
> >
> > > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driv=
ers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > index 39a65e9753ab9..82b15f1c673e3 100644
> > > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > @@ -4125,13 +4125,22 @@ stmmac_setup_dma_desc(struct stmmac_priv *pri=
v, unsigned int mtu)
> > >
> > >       len =3D mtu + ETH_HLEN + 2 * VLAN_HLEN + ETH_FCS_LEN;
> > >
> > > -     /* Returns 0 or BUF_SIZE_16KiB if len > 8KiB and dwmac4 or ring=
 mode */
> > > -     bfsize =3D stmmac_set_16kib_bfsize(priv, len);
> > > -     if (bfsize < 0)
> > > -             bfsize =3D 0;
> > > +     if (!dwmac_is_xmac(priv->plat->core_type) && !priv->plat->enh_d=
esc) {
> > > +             /* Normal descriptors have an 11-bit buffer size field =
and RX
> > > +              * DMA requires a bus-width multiple. Cap dma_buf_sz to=
 a
> > > +              * single aligned buffer1 (BUF_SIZE_2KiB) since normal
> > > +              * descriptors do not program a buffer2 address.
> > > +              */
> > > +             bfsize =3D min(stmmac_set_bfsize(len), BUF_SIZE_2KiB);
> >
> > [Severity: Medium]
> > With dma_buf_sz capped at BUF_SIZE_2KiB here, and ndesc_init_rx_desc() =
no
> > longer programming RBS2, a normal descriptor RX buffer holds at most 20=
32
> > bytes. The MTU limits for these cores are unchanged, though. max_mtu is
> > still SKB_MAX_HEAD(NET_SKB_PAD + NET_IP_ALIGN), and stmmac_change_mtu()=
 only
> > does:
> >
> >         if ((txfifosz < new_mtu) || (new_mtu > BUF_SIZE_16KiB))
> >                 return -EINVAL;
> >
> > So MTUs above about 2014 (about 2006 with the double VLAN allowance) ar=
e
> > still accepted. Won't every received frame over 2032 bytes then spill i=
nto a
> > second descriptor and be dropped by ndesc_get_rx_status()?
> >
> >         if (unlikely(!(rdes0 & RDES0_LAST_DESCRIPTOR))) {
> >                 x->rx_length++;
> >                 return discard_frame | rx_not_ls;
> >         }
> >
> > The only visible sign is the rx_length counter. Chain mode devices such=
 as
> > sun8i used RBS1 =3D 2047 and received 2033..2044 byte frames in a singl=
e
> > descriptor. Those frames are now always dropped.
> >
> > The commit message documents this trade-off. Could max_mtu for normal
> > descriptors, or the check in stmmac_change_mtu(), be lowered to match t=
he new
> > single buffer limit? That would reject the configuration instead of los=
ing
> > traffic silently. This is still present at the end of the series.
> >
> > > +     } else {
> > > +             /* Returns 0 or BUF_SIZE_16KiB if len > 8KiB and dwmac4=
 or ring mode */
> > > +             bfsize =3D stmmac_set_16kib_bfsize(priv, len);
> > > +             if (bfsize < 0)
> > > +                     bfsize =3D 0;
> > >
> > > -     if (bfsize < BUF_SIZE_16KiB)
> > > -             bfsize =3D stmmac_set_bfsize(len);
> > > +             if (bfsize < BUF_SIZE_16KiB)
> > > +                     bfsize =3D stmmac_set_bfsize(len);
> > > +     }
> >
> > [ ... ]
> >
> > --
> > Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/pat=
chset/20261213112607.477267-1-wens%40kernel.org

