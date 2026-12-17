Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69FB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:32:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N777Yp4c;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pe/xb6fx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FdloeDBd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tpWTq6ZffJpNWiwwr/Z3fo/F6JCEc6g6wt+aKeN1JnI=; b=N777Yp4ciz9hFuoqk4jU0aiHp+
	F8e95JhTC9IjLx/RcDtMz6eElHraejYQ5tlS0FzmcBfVAZrgwskzetnITXBld/JVSFDXXk3EZWY4Z
	uFoxAK1mDeb5fAKeA8GZDHmom0LQh8fCXe0nMJ3ePe6tdbfIEEF6FOT+9MsFBYLIvNpU4NV9HFXX4
	BCNQPEX8vX43U157QtDinwUx9RL/PifGSsCxSWkSWUxPx5pCnTuOgbgCAQ/ci1/2dXBYm1JvReeH9
	uCdy8BGoXUMCaWNDJ4SiUORDnVKGHnyQG2WVGBvNfDfjI2Q2pAwW5hlJ+wUzyfVHaSjRXPn1hxb0t
	4R3EVg7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCWS-0000000H4qL-2Yni;
	Thu, 17 Dec 2026 14:31:56 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCWO-0000000H4pn-44W4
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:31:55 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQgG23463661
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:31:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tpWTq6ZffJpNWiwwr/Z3fo/F
	6JCEc6g6wt+aKeN1JnI=; b=pe/xb6fx1aPM/NkKTmjW/zRLiRdz0bGat9d4zqGI
	VTD7QoAny68BMUaorHace2vEuvdWZDbfL08NesBg+Cmf1t0skUW5U7EEX7EtMyZS
	t2xkOY50Qb7yXLsolpqFo2x7aS0tQO0SoqAXuEJo47+py0gN9Q1o1yc8owRJ/RoO
	SWzpriCM7HPxqvlZbjxvuyjMQqR7rSsLyMlt3ZMBk4yKeG/nLH6aVLvxd6qXc9B+
	LyPElcbZFXYXmjaNi7Svt+bN0UX4HhCPXNZFlqmAWVvvoV/BUpond+3CZUwYg9xG
	mGIy2GBpUbhDi7h6TCZum3N1IjkiDI55uWRvrJdjk8U0MA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgjhqb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:31:51 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a1868f1d81so87610241.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797517911; x=1798122711; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tpWTq6ZffJpNWiwwr/Z3fo/F6JCEc6g6wt+aKeN1JnI=;
        b=FdloeDBdjpXyqVk6pR2cj3QMWcDbv4k81uNq/eW8DmimgGgwWMHncMf0/Djoz86Jc+
         g1KxgDsKNcFVAYbVuH+szrT+uAl7ExJ2w2ARm4KxyHcxXuEvb6mLk9By8amVJwvarUIr
         RBdvoHXlIE8iv1cXEmtVo+L14+vWpBost+Gti1dqlOssEkdOBDJVzM4GZDoY0vyRyIGl
         l3U30C7J8dusYX/7UC05BGxPs9kTEkS+jMSU6nqekIPFNxK37aXKX6ZxX16ophzJHkMc
         uh7+cyjoYipq0ej6lylsvYu4Em0u+F1qDM5NEb419w6APubCkpos95F2vkXqi7PyoJ9R
         qT5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517911; x=1798122711;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tpWTq6ZffJpNWiwwr/Z3fo/F6JCEc6g6wt+aKeN1JnI=;
        b=1r3VPG+PFhDXv9wq+14suoUQNySmFDYM0WIkKForqJyxWfJvGS3bqzP8vHCorDdpnk
         5ktsoqq355P40G0/VDrllMgZWT+OklNimSMBRgVYsQ7wBi+oTlWO+H4lxnmD/tdTdwNo
         ijGbqbQtYYtc4RiK19ihQvVljVmBqRZCEES19w42AE7XpRPzD5aDWpSHMacATABmiDRr
         J+5lT3oshFH/XpDz5LsujA2SHz1xRDVkrM2DP076fUNTzzVMYpUf6rbBxs1Pd7nEZyaJ
         pfoOIaQEpoV98EjNYDnc3JtfW2iCko9gcUiScK5yxDoADr/Ijo4PnB+Tfj3XTQlq2DKp
         tM5Q==
X-Forwarded-Encrypted: i=1; AL+hErEQ3VZnXonAO4Nc9UYVu685mfLBxWZFymg3Z3puy3HzKU/G6sAZLZUUR6RQCj3hM0uqTGIuFJxBi83qMHtekiVQ@lists.infradead.org
X-Gm-Message-State: AB4q+uHukOJRpHUr3pF7SFMOr175zM0SY7rALe7mr9GvWluYT088UIFa
	BW4F42Y+7XFtCE6iy7myxBkpuc7qJ3fZ/KWb5Oz0+vHFTL9JKsLKqu8Ch0rkNgRY0jl/iP+lnzB
	JtI0RP6RpFkiZDCrUJ1n4AXz7fk9xrlpsUwPiT0OddH1RtUgFTNG/MtZOm6SXKGtlZ2s/LFeEna
	To5g==
X-Gm-Gg: AZFdTZeoJ8ecu2+dEi3N2yHavXL6YvR8uocXL1UNfxsCHiEIxoiu6CpXuduq+ZolPa5
	Oon/oH1VqdrTJXN03o8smWvynk4KtEvNS1YbngvRvEdRrJAPjeAU1jRNamKKujZZwHW9+YLZ8ju
	wnzAv0ll89cbu8K91+GRMMgdcd+TpfQZZMrFfz9IzrszntV/p4DkLkEspuY0gTYYOLds3bWFnKs
	Yw9OIQQwsV9UTK40vPoQ9Y3fIw46BgOAhaxeLFfNpL2BddjDmHaaxO9X+NYGfxYwjU/Gdq0GGJk
	LaOrWELFXCCOwQbu8WynR+0zf3NWr3bblq9bb1QGOeEjrmUjjY5tCRrBe5y1wpBKuFmrSLA5VA0
	tG6pDfYhRLtKrmT9k/nfUTcvGqWD1WBAifpwk/WC4IUmrA5DpAhwyLfTjVgjsN4CbwG0OpcG95n
	U=
X-Received: by 2002:a05:6122:d92:b0:5ea:c9ab:bd86 with SMTP id 71dfb90a1353d-5f1bfb8bbd6mr593034e0c.21.1797517910290;
        Thu, 17 Dec 2026 06:31:50 -0800 (PST)
X-Received: by 2002:a05:6122:d92:b0:5ea:c9ab:bd86 with SMTP id 71dfb90a1353d-5f1bfb8bbd6mr592924e0c.21.1797517909467;
        Thu, 17 Dec 2026 06:31:49 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec1eaea34bsm4860527f8f.21.2026.12.17.06.31.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:31:48 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:47 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: wens@kernel.org, netdev-bot+sashiko@kernel.org, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
        pabeni@redhat.com, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, aiyengar1990@gmail.com,
        david.laight.linux@gmail.com, james.hilliard1@gmail.com
Subject: Re: [PATCH net v2 1/2] net: stmmac: align BUF_SIZE_2KiB to 16 bytes
 within 11-bit descriptor field
Message-ID: <ayPyU06We7WEdyyy@lore-desk>
References: <20261213112607.477267-2-wens@kernel.org>
 <179744560788.3136.5042029879660244897@kernel.org>
 <CAGb2v66XN8R=5k+Xnk3SA_2D_v1RWfX+wmg9rGBVWs0soMKPYg@mail.gmail.com>
 <CAGb2v65UE+xvSv4=9qt=NTKBg-ism2SVsCFcsrvAKfK4Cxi0+Q@mail.gmail.com>
 <c7ceb939-d464-4844-a58a-0f914f7419c6@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="GhP8ouIVmXbfoDo9"
Content-Disposition: inline
In-Reply-To: <c7ceb939-d464-4844-a58a-0f914f7419c6@bootlin.com>
X-Proofpoint-GUID: KEBbtGqe3W6d6Sra0MiWMMGaKPlVqx-6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NyBTYWx0ZWRfX9IDlCV8+660L
 tc0fLRmpmaG7o5lv0a7nn+Y/RZLabav2q89B7r14IHOTsIdDPDxZLNAHP+pi34FYf797yqziaaj
 MeMuirUJJFQNq7l74ciQ59i2epa8O7WrhlMMEu3DddG9h4DlNQoe53OJTI2ML79whVt1BomNOPc
 Ae4bomZNYNi7Qs/nefWpFHO1lg94YQdQbc99FnDaWkaANUxAcKyVMWr4UxEBdWQaBtX9gJD2E0V
 W24XpzwxvuTwojQSjw2BvcOscgRm8XDErZpxgctUmP/xS0nto8Zh2DskbhfOJTRI7Y+lINsst7g
 dddJjoT7F6znZVCwXh15oi0MWDSQO508drkZ3Glk3isDA5nHjcmhKRfJcPrz76E8KxPGwF2rdAO
 G5hdDdL02YzkdP2fx26VSOJOq63PI9nA4H7QLU33E8xsNnTJujhyPdHmtUwduQCzhHEKSaZ9nOx
 pLxSNqrTD4427JlDWFA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NyBTYWx0ZWRfX/Y/cNDOyhYgN
 49SCcnlsPYCa4eGBM0TiDPhpWI+ycke+HS4q4otjkfJSs58xUMIhVj/5wqRYevT5uso1UAmB1kd
 EhnS+TIXp6b6xyJqnvojcW+B28oi1As=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23f257 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=9R54UkLUAAAA:8 a=UGGHug5Bf8gXgHU7IVoA:9 a=QEXdDO2ut3YA:10
 a=Z9W6ZsBbMW5Z6HaPMRMA:9 a=TOPH6uDL9cOC6tEoww4z:22 a=YTcpBFlVQWkNscrzJ_Dz:22
X-Proofpoint-ORIG-GUID: KEBbtGqe3W6d6Sra0MiWMMGaKPlVqx-6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170057
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_063153_136108_4DFFD14E 
X-CRM114-Status: GOOD (  46.97  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--GhP8ouIVmXbfoDo9
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

>=20
>=20
> On 12/17/26 11:14, Chen-Yu Tsai wrote:
> > Hi,
> >=20
> > On Thu, Dec 17, 2026 at 4:19=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> =
wrote:
> >>
> >> On Thu, Dec 17, 2026 at 2:26=E2=80=AFAM <netdev-bot+sashiko@kernel.org=
> wrote:
> >>>
> >>> Thank you for your contribution! Sashiko AI review found 2 potential
> >>> issue(s) to consider.
> >>>
> >>> Critical: 0 =C2=B7 High: 0 (1) =C2=B7 Medium: 1 =C2=B7 Low: 1
> >>>
> >>> If you believe none of the issues are legitimate, please reply to each
> >>> issue of Medium severity or higher and explain why the AI is wrong.
> >>> If any of them are legitimate and you plan to respin, please let patc=
hwork
> >>> know by including "pw-bot: cr" as a separate line at the end of your =
reply
> >>> (one such reply per series is enough).
> >>>
> >>> - [Medium] For normal descriptors, the patch hard-caps the RX buffer =
at
> >>>   2032 bytes but leaves the MTU limits as they were.
> >>
> >> This is covered by Arun's patch "net: stmmac: Limit the MTU of normal
> >> descriptors to one RX buffer", but it targets net-next and has changes
> >> request.
> >>
> >> Either way RX MTU > 2040 or 2044 is already broken due to size
> >> alignment issues, as mentioned in the commit message.
> >>
> >>> - [Low] Lowering the shared BUF_SIZE_2KiB constant from 2048 to 2032
> >>>   (common.h:526) also changes RX buffer sizing on enhanced-descriptor=
,=E2=80=A6
> >>
> >> Functionality is not affected, but memory usage is. I think a follow
> >> up patch excluding stmmac_get_bfsize() use from normal descriptors and
> >> then cleaning up the buffer size macros would make this cleaner.
> >=20
> > Actually, I think I can limit the changes to normal descriptor setup,
> > use a new macro name for the RX descriptor buffer size limit and not
> > touch BUF_SIZE_2KiB. That might be less confusing.
>=20
> I'm cool with this approach yes

+1

Regards,
Lorenzo

>=20
> Maxime
>=20
> >=20
> > Maxime and Lorenzo you both already gave your Reviewed-bys, so I'd like
> > to know which way you prefer.
> >=20
> >=20
> > Thanks
> > ChenYu
> >=20
> >>> Pre-existing issues:
> >>> - [High] This problem wasn't introduced by this patch, but the patch
> >>>   edits the affected function and leaves it broken.
> >>
> >> This is fixed by Arun's patch "net: stmmac: Drop TX buffers too long f=
or
> >> normal descriptors":
> >> https://lore.kernel.org/r/20261128-stmmac-ndesc-tx-len-v1-1-69f737224d=
c0@gmail.com
> >>
> >>> --
> >>>
> >>> net: stmmac: align BUF_SIZE_2KiB to 16 bytes within 11-bit descriptor=
 field
> >>>
> >>> This patch lowers BUF_SIZE_2KiB from 2048 to 2032 so it fits the 11-b=
it
> >>> normal descriptor size field and is aligned to the DMA bus width. It =
drops
> >>> the "- 1" workaround and the RBS2 programming for normal RX descripto=
rs, and
> >>> caps dma_buf_sz at BUF_SIZE_2KiB for normal descriptors. The normal
> >>> descriptor TX ring split stays at 2047.
> >>>
> >>>> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/=
net/ethernet/stmicro/stmmac/common.h
> >>>> index a972bee66504b..aa0f6c1f4bfb8 100644
> >>>> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> >>>> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> >>>> @@ -523,7 +523,7 @@ struct dma_features {
> >>>>  #define BUF_SIZE_16KiB 16368
> >>>>  #define BUF_SIZE_8KiB 8188
> >>>>  #define BUF_SIZE_4KiB 4096
> >>>> -#define BUF_SIZE_2KiB 2048
> >>>> +#define BUF_SIZE_2KiB 2032
> >>>
> >>> [Severity: Low]
> >>> Does lowering the shared constant also change RX buffer sizing on enh=
anced
> >>> descriptor, GMAC4 and XGMAC cores?
> >>>
> >>> Those cores still go through stmmac_set_bfsize() in the else branch of
> >>> stmmac_setup_dma_desc():
> >>>
> >>>         else if (len > BUF_SIZE_2KiB)
> >>>                 ret =3D BUF_SIZE_4KiB;
> >>>         else if (len > DEFAULT_BUFSIZE)
> >>>                 ret =3D BUF_SIZE_2KiB;
> >>>
> >>> For len 2033..2048 (MTU 2007..2022), they now get dma_buf_sz =3D 4096=
 instead
> >>> of 2048. Then __alloc_dma_rx_desc_resources() computes:
> >>>
> >>>         dma_buf_sz_pad =3D stmmac_rx_offset(priv) + dma_conf->dma_buf=
_sz +
> >>>                          SKB_DATA_ALIGN(sizeof(struct skb_shared_info=
));
> >>>         num_pages =3D DIV_ROUND_UP(dma_buf_sz_pad, PAGE_SIZE);
> >>>
> >>> With 4K pages that goes from one page to two, and the page_pool switc=
hes to
> >>> order-1 allocations.
> >>>
> >>> 2048 is already a multiple of 4, 8 and 16, and it fits the enhanced, =
GMAC4
> >>> and XGMAC size fields. The commit message says:
> >>>
> >>>   Because stmmac_set_bfsize() is shared across all cores (including 6=
4-
> >>>   and 128-bit DMA cores), BUF_SIZE_2KiB must be 16-byte aligned just =
like
> >>>   DEFAULT_BUFSIZE (1536), BUF_SIZE_4KiB (4096), and BUF_SIZE_16KiB
> >>>   (16368).
> >>>
> >>> but 2048 already meets that requirement. Only the 11-bit normal descr=
iptor
> >>> field needs a smaller value.
> >>>
> >>> The patch already adds a normal-descriptor-only branch in
> >>> stmmac_setup_dma_desc() and a cap in ndesc_init_rx_desc(). Could the =
2032
> >>> limit stay local to normal descriptors? If not, could the commit mess=
age
> >>> mention the change for the other cores?
> >>>
> >>>> diff --git a/drivers/net/ethernet/stmicro/stmmac/descs_com.h b/drive=
rs/net/ethernet/stmicro/stmmac/descs_com.h
> >>>> index 9d1a94a4fa49c..9ac37f53d556f 100644
> >>>> --- a/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> >>>> +++ b/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> >>>
> >>> [ ... ]
> >>>
> >>>> @@ -80,7 +72,7 @@ static inline void ndesc_end_tx_desc_on_ring(struc=
t dma_desc *p, int end)
> >>>>  /* The maximum buffer 1 size is 2KiB - 1, limited by the mask width=
 */
> >>>>  static inline void norm_set_tx_desc_len_on_ring(struct dma_desc *p,=
 int len)
> >>>>  {
> >>>> -     unsigned int buffer1_max_length =3D BUF_SIZE_2KiB - 1;
> >>>> +     unsigned int buffer1_max_length =3D FIELD_MAX(TDES1_BUFFER1_SI=
ZE_MASK);
> >>>>
> >>>>       if (unlikely(len > buffer1_max_length)) {
> >>>>               p->des1 |=3D cpu_to_le32(FIELD_PREP(TDES1_BUFFER2_SIZE=
_MASK,
> >>>
> >>> [Severity: High]
> >>> This isn't a bug introduced by this patch, but this function is being
> >>> modified here. Can a normal descriptor TX buffer longer than 2047 byt=
es
> >>> reach this split without a valid TDES3?
> >>>
> >>> stmmac_xmit() only checks for jumbo frames on enhanced descriptors:
> >>>
> >>>         if (enh_desc)
> >>>                 is_jumbo =3D stmmac_is_jumbo_frm(priv, skb->len, enh_=
desc);
> >>>
> >>> So the normal descriptor jumbo handling in chain_mode.c and ring_mode=
=2Ec is
> >>> never reached, even though it holds the TX-side BUF_SIZE_2KiB users. =
The
> >>> non-jumbo head and fragment paths only set des2 with
> >>> stmmac_set_desc_addr(). They then pass nopaged_len or the fragment si=
ze,
> >>> which can be above 2047, to stmmac_prepare_tx_desc().
> >>>
> >>> In ring mode, ndesc_prepare_tx_desc()->norm_set_tx_desc_len_on_ring()
> >>> programs TBS1 =3D 2047 and TBS2 =3D len - 2047. ndesc_ops has no
> >>> set_sec_addr(), and ring_mode.c jumbo_frm() is the only TX writer of =
des3.
> >>> TDES3 therefore stays 0, or whatever clean_desc3() left there.
> >>>
> >>> Would the MAC then fetch len - 2047 bytes from a bus address the driv=
er never
> >>> mapped and send them on the wire? With an IOMMU, would it fault inste=
ad?
> >>>
> >>> In chain mode, norm_set_tx_desc_len_on_chain() does:
> >>>
> >>>         p->des1 |=3D cpu_to_le32(len & TDES1_BUFFER1_SIZE_MASK);
> >>>
> >>> A 2048 byte buffer is therefore programmed as 0 bytes, and 2049..4095=
 bytes
> >>> wrap modulo 2048.
> >>>
> >>> The MTU path does not seem to prevent this. Normal descriptor cores g=
et
> >>> max_mtu =3D SKB_MAX_HEAD(NET_SKB_PAD + NET_IP_ALIGN), around 3.7K wit=
h 4K
> >>> pages. stmmac_change_mtu() only checks txfifosz and BUF_SIZE_16KiB. W=
ith an
> >>> MTU above about 2033, an ordinary UDP send can build a linear skb head
> >>> larger than 2047 bytes.
> >>>
> >>> This looks like the TX counterpart of the RBS2-without-RDES3 problem =
that
> >>> this patch removes from ndesc_rx_set_on_ring(). The v2 changelog also
> >>> mentions TX spilling into an uninitialized TDES3.
> >>>
> >>> Would one of these options work?
> >>>
> >>> - program TDES3 =3D des2 + 2047 in ring mode
> >>> - send normal descriptor TX through a working split path
> >>> - cap max_mtu for normal descriptors so TX buffers cannot exceed 2047=
 bytes
> >>>
> >>> The follow-up commit "net: stmmac: align BUF_SIZE_8KiB to 16 bytes wi=
thin
> >>> 13-bit descriptor field" does not change this, so it is still present=
 after
> >>> that commit.
> >>>
> >>> [ ... ]
> >>>
> >>>> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/dri=
vers/net/ethernet/stmicro/stmmac/stmmac_main.c
> >>>> index 39a65e9753ab9..82b15f1c673e3 100644
> >>>> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> >>>> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> >>>> @@ -4125,13 +4125,22 @@ stmmac_setup_dma_desc(struct stmmac_priv *pr=
iv, unsigned int mtu)
> >>>>
> >>>>       len =3D mtu + ETH_HLEN + 2 * VLAN_HLEN + ETH_FCS_LEN;
> >>>>
> >>>> -     /* Returns 0 or BUF_SIZE_16KiB if len > 8KiB and dwmac4 or rin=
g mode */
> >>>> -     bfsize =3D stmmac_set_16kib_bfsize(priv, len);
> >>>> -     if (bfsize < 0)
> >>>> -             bfsize =3D 0;
> >>>> +     if (!dwmac_is_xmac(priv->plat->core_type) && !priv->plat->enh_=
desc) {
> >>>> +             /* Normal descriptors have an 11-bit buffer size field=
 and RX
> >>>> +              * DMA requires a bus-width multiple. Cap dma_buf_sz t=
o a
> >>>> +              * single aligned buffer1 (BUF_SIZE_2KiB) since normal
> >>>> +              * descriptors do not program a buffer2 address.
> >>>> +              */
> >>>> +             bfsize =3D min(stmmac_set_bfsize(len), BUF_SIZE_2KiB);
> >>>
> >>> [Severity: Medium]
> >>> With dma_buf_sz capped at BUF_SIZE_2KiB here, and ndesc_init_rx_desc(=
) no
> >>> longer programming RBS2, a normal descriptor RX buffer holds at most =
2032
> >>> bytes. The MTU limits for these cores are unchanged, though. max_mtu =
is
> >>> still SKB_MAX_HEAD(NET_SKB_PAD + NET_IP_ALIGN), and stmmac_change_mtu=
() only
> >>> does:
> >>>
> >>>         if ((txfifosz < new_mtu) || (new_mtu > BUF_SIZE_16KiB))
> >>>                 return -EINVAL;
> >>>
> >>> So MTUs above about 2014 (about 2006 with the double VLAN allowance) =
are
> >>> still accepted. Won't every received frame over 2032 bytes then spill=
 into a
> >>> second descriptor and be dropped by ndesc_get_rx_status()?
> >>>
> >>>         if (unlikely(!(rdes0 & RDES0_LAST_DESCRIPTOR))) {
> >>>                 x->rx_length++;
> >>>                 return discard_frame | rx_not_ls;
> >>>         }
> >>>
> >>> The only visible sign is the rx_length counter. Chain mode devices su=
ch as
> >>> sun8i used RBS1 =3D 2047 and received 2033..2044 byte frames in a sin=
gle
> >>> descriptor. Those frames are now always dropped.
> >>>
> >>> The commit message documents this trade-off. Could max_mtu for normal
> >>> descriptors, or the check in stmmac_change_mtu(), be lowered to match=
 the new
> >>> single buffer limit? That would reject the configuration instead of l=
osing
> >>> traffic silently. This is still present at the end of the series.
> >>>
> >>>> +     } else {
> >>>> +             /* Returns 0 or BUF_SIZE_16KiB if len > 8KiB and dwmac=
4 or ring mode */
> >>>> +             bfsize =3D stmmac_set_16kib_bfsize(priv, len);
> >>>> +             if (bfsize < 0)
> >>>> +                     bfsize =3D 0;
> >>>>
> >>>> -     if (bfsize < BUF_SIZE_16KiB)
> >>>> -             bfsize =3D stmmac_set_bfsize(len);
> >>>> +             if (bfsize < BUF_SIZE_16KiB)
> >>>> +                     bfsize =3D stmmac_set_bfsize(len);
> >>>> +     }
> >>>
> >>> [ ... ]
> >>>
> >>> --
> >>> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/p=
atchset/20261213112607.477267-1-wens%40kernel.org
>=20

--GhP8ouIVmXbfoDo9
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayPyUwAKCRA6cBh0uS2t
rHjkAQCujjdeDMZO3V507mf1kwxOlXLXNIjahWZoSFvCFNu/1wD/YNpQ7SAw505t
T7oNzt0rsYG4vtQ+ymE2Ex61RTzlNwk=
=YZvg
-----END PGP SIGNATURE-----

--GhP8ouIVmXbfoDo9--

