Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE4A606A698
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 04:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qEJShWRV;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z5Orop25;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cNhiCOGZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D0hUg0yGSBY3sSVp67/Me9VqImC9RgUhSTJk6Xnjs3M=; b=qEJShWRVS38Jzy
	Kxiy/7zDYDKgRfOhJjsIkYOVsRmc3kjym0IilfJtoXTLKD7wRNXn0zCyALkana0SRMGwqel3qFfSL
	IV7N3iwZ06CCwW7U+GEjL1jQpJTnvpIhTFWDKg6bKWkLnCPc1jpKtwxcyuMA6eqZi1m3gk6XGIjMo
	ukIWgNcuGRJY52MgQIu9EJyyHw/rmgT0at2hSbsUh8YJ+oq4mI+AVYsVL89EsZFCB0N7JXci2EnTC
	/lPYWhUs7tpoY2ybbDE8TEbDr1ogFnQLeGjOSKsP/9UgaWn+qemuCN2VuPgPXDlpzt9yrbvhAa9y3
	AdTxGsFCjPIEddkddsXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrAN-00000009dpJ-3jLn;
	Tue, 22 Dec 2026 04:07:59 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrAK-00000009dow-3CqP
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 04:07:58 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0k3rU3065827
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 04:07:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D0hUg0yGSBY3sSVp67/Me9VqImC9RgUhSTJk6Xnjs3M=; b=Z5Orop25OPijHhIN
	HQtsEL6D7S3G0cdUKWtZpJUMhDvSe8Aa9HpDYMezYxS58pYGCiGLVY+DN8SmGMHy
	Ot+8yGHpF71sxCt6NtCdDkFSHUDnQAym/L7YSpL4PhZn0IBnjJ59sqVsP/9f0OE5
	TQthALVnNtzXlrXpguItKSiuzZOaTB8XbG5BZT3EU4nzPGGFTwaEzgFAG2a7xGAJ
	peINt/KkXrapWjcEV2YUNjGh6gI4wBgXZoPwvnMI4Fax94KhkN7CJnn0kx7rKvZb
	PCv07UKa/HRaY/LVEHjVXD1fgiXJ6EkBwfKQGeflCLwqyJaAHcaAdWcq/iHptQC9
	5+6cOw==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq63pjmmj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 04:07:55 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-836c416b236so6143997b3.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 20:07:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797912475; cv=none;
        d=google.com; s=arc-20260327;
        b=Ch6NxRjvF/wnpUrwgEq/fh+O3gANPG8We87eGGOYmVC8soPEmUh8DY3u+tWscq54/C
         wg6qtWyLJRZ4KFQ7NGLisXVwbS6MRwoWZX/zaDS6itegUIQXIKRyjFldwgJ5QG8UtsFo
         xM0ZtHhmKG+ruqaYxO8zvMrJlIvHDZCKfKiUtG6Bi/EWm3IZzVcK5jsXd0jrFFQaBy5Q
         XgQbPSKsiseLDVj1DQ9HJ/NXk2MFOtQLCM6V6t7VeKsID2r8LXUVLi1iwFuKUFBJSOxY
         j8bnmYbB5OLnRS32XB5TSo3Nz8PKXWqxKYhD6v6oYlZ8lrcw525nn6YZBuwVFpw9RMJX
         quUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D0hUg0yGSBY3sSVp67/Me9VqImC9RgUhSTJk6Xnjs3M=;
        fh=BeLoyEV3iK1g6bm/5/O3EdoKyeVlqc3EPmZmS7/Y3qI=;
        b=DkHcipfUFbAXilrc49t77rtEPDcsroWibMouoMhQCQe7+YKwFmO92oLrXA9UFplGty
         M/p42QKnAuG2P0UsyTFS6+ZwITKfGNRJwVye+jfbyaoL8eRUX5yJb5wo/PdoZTjLodpD
         DWgY4FvQ/3TzVkGXqQ2Reo2+yz/cayoWwkDAdIuHZh1WzTfgbqAvKwgo8+XNrtDasLU2
         auDEawB9N01tGkXCIs91eUBN9xY97zA3oneyXKVsS0cwF5khEyYCDpH3E9Pp9QN6gVq2
         atEBwfL6hY0Z6nVEicvHBPy2BPeBXfTBaJ+o52WoYMFY1TjuZM8BSjeYiwxoJBU4HO/m
         J0Kw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797912475; x=1798517275; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D0hUg0yGSBY3sSVp67/Me9VqImC9RgUhSTJk6Xnjs3M=;
        b=cNhiCOGZIzZ5v9nZD+cibL+L/9xoMRY+hiULDO6w8hap5GPSRK00nfn5f564TfDrJR
         DUZZ5oYPskst4nNkzEEBm06YnbG+VaN2MxkXD7EkTUSvRWSKKKQ826okdocDTFmPjhSD
         RY9zQlxyA/PJ41mU45Avt2Z/5N9s6vNtowvv16dyx9XWK2ul3Xgx92Phd9nNzdrY62L8
         FxzIZRrHvnbJudE/LzYmJnrN4tGzvERtmU3SbTY6cn+R1BGioFfCi36pv6MdUbUSdTi8
         cgweIaKbxTH8NnizWr4bcNnSBEh0IU4XT9t6kQWdWHUgwRC8apnC5wS4CdDoceR9FI1/
         m2xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797912475; x=1798517275;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D0hUg0yGSBY3sSVp67/Me9VqImC9RgUhSTJk6Xnjs3M=;
        b=nFvMLsmlRkm3zk+qICB11M/8gzZB5laDT0b2OZ/mC2wM2NK7ZTZiqaJMqnTJlyc5qp
         Q1ecALxynphQMYpgvDls/OVLJgxvTcSiVcWfaQCdsP24GDNPkSA2c/2zPDs592YKD81e
         a7gnR0TlhMnD5/ueWtEIu/fMbFf0hEwr5jEkvC2ExcOY55OiPqBB4SkkpbXMsmc2HxaG
         nYClvYdgYyLAW+Ksf8GxuZK6jCKdbWjxAZU1HhNgR/IdEZMjvFny2DdR71x5XktJa9Ra
         mTLWEAzbkPYz6dq0DuQ4k/05E0LqRd9jCqVsFmnuKhqSHs0cyhTOYTquKefWB3M7ghPz
         aGHQ==
X-Forwarded-Encrypted: i=1; AL+hErG8/sCwzs99A8vId8ugoDwooZcismHndT92eDow9B1GUyyQXptI3MrsKQyY59vuljJoV1ztNkyNOIYSBhJdVC0m@lists.infradead.org
X-Gm-Message-State: AB4q+uESDKGfOojztFxL+aZU9/hYlFjeVTNil0KfDSYKA1+J0l7RJq3b
	CZ5ml0BTD3HYHmTd3GZ/U6fYOdR79OJAz6W8H/+GVGZVGK+JdRrDZ8V9Wi0dkbaHylolXku9Cgg
	tRnbQzNiqyJRBY2P+s+HjphbvryWHxbXn0lBGFmowtB6/7gQzoc29m7SJfa33xdK86GVQ1/7eXk
	zzRYE6Ccenxk+evkyKakjYtmv6QbN3Zb4M1XmV8k6K+g5vzSnLoUMc
X-Gm-Gg: AZFdTZe3H0lTVA3sbp8GJ48RZRSCUYfySYI4DFXSuvsE/rsFZpc5lLFWYiIirH1Ui3V
	WMLzefsHxWb39ThtDJSDD8DvJEOLiV+5zG5ZNYz87uQyTobteEc/hnylKIikRQQGBCS1gKLwtqx
	XzugK3nm4es1TDhFKfuwtfkjDec1dGCzdMyYqDFrWLiphg5DUKrRz81U3P57syEovZuC6G
X-Received: by 2002:a05:690c:30a:b0:8b9:10aa:65fe with SMTP id 00721157ae682-8b919304495mr1664077b3.57.1797912474567;
        Mon, 21 Dec 2026 20:07:54 -0800 (PST)
X-Received: by 2002:a05:690c:30a:b0:8b9:10aa:65fe with SMTP id
 00721157ae682-8b919304495mr1663997b3.57.1797912474018; Mon, 21 Dec 2026
 20:07:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-stmmac-safety-fixes-v6-2-faa1ed842f2e@oss.qualcomm.com> <179783995950.3147.7480842899765851564@kernel.org>
In-Reply-To: <179783995950.3147.7480842899765851564@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:07:42 +0800
X-Gm-Features: Aa3M54qs0Q0MDBMUYQz0Dotv5uKknX6BHUBFJ2zYnzHdmm88GPVeY6pTTYLysAs
Message-ID: <CAPTcHHQuC5mKLQN5V4YkPTAUj-SR5zpn65EBya2jHupSs3wtcA@mail.gmail.com>
Subject: Re: [PATCH v6 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: netdev-bot+sashiko@kernel.org
Cc: mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, mcoquelin.stm32@gmail.com,
        alexandre.torgue@foss.st.com, brgl@kernel.org, bigeasy@linutronix.de,
        clrkwllms@kernel.org, rostedt@goodmis.org, linux@armlinux.org.uk,
        ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
        john.fastabend@gmail.com, sdf@fomichev.me, fancer.lancer@gmail.com,
        andrew@lunn.ch, netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Su0Fe/O0 c=1 sm=1 tr=0 ts=6b29f79b cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=9R54UkLUAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=WRmmROwdyCZJTtl10OUA:9 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
 a=YTcpBFlVQWkNscrzJ_Dz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxMiBTYWx0ZWRfXzlWbPyQ4+ZPA
 ZZs71oWitJD/PpFg20Fu/CHm1HoGoNQtC/B4ftkC2vIj/BQjSE6aOD5CuWt4n5bdjEhqHVM/hiN
 z5qGH37kx80ikj94rwGifWmPDvacRoE=
X-Proofpoint-GUID: oB_egJitSN77X5uXXOUNqYltcEuJeyF3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxMiBTYWx0ZWRfX+LuBfhjgP8tL
 tMyqzgHujHFcxOUx1b6jV/i9iDNnmmFIQwljDmHxXBiwnpH1A4b0KPZKGfs8EmoPYWlQelA8J0Z
 zLnxVOhBuu6k7Kjx/ZS+d/8RzvzZCECrVmNK6ZekqJ4PD+lshiAb1lpg28bFAwFSNvZpg6o6iA4
 551RuRbsHFoKQV7OjmV52VpCQILJEFcItMZwntSSDluibAFXbqTaTH49m/iI9QnFvAciQVLv5ZM
 9tGCETCLgO/ZH6CKBnSW1alM3pzZ6G0EzUqdMUZo4KTJ3FwEBwZRrvdVVT9OyTeUlR6jmXppHsb
 deiUY72Z+9647AV3pTkp8sjysJ3n1M/4X9PuZIb5b2q88CoQHsbGF4rKvrcbra0v2YzASXaNWo7
 MZzLFBv2bzHG/emWzf0Gqn0HpABz/Na6+HSoxS+HnMPFJcfKIZwOTXRel1lWP7Xn/xX3XkNAlZ9
 bEaAXO2mDe5dgqu5xLg==
X-Proofpoint-ORIG-GUID: oB_egJitSN77X5uXXOUNqYltcEuJeyF3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220012
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_200756_843827_02697765 
X-CRM114-Status: GOOD (  38.97  )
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 3:59=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 9 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 7 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] With an XDP program attached, the FuSa safety features stay off
>   after every open, resume or reset.
> - [Medium] The disable-and-drain step before request_irq() was added only
>   to stmmac_hw_setup(), which the __stmmac_open() path uses.
> - [Medium] The commit message says the mask-and-drain happens 'when
>   called with a zeroed safety_cfg'.
> - [Medium] A patch tagged Fixes: and therefore headed for stable also
>   adds features and user-visible ethtool -S strings, and the message=E2=
=80=A6
> - [Medium] XGMAC_RXFCEIE is defined as BIT(16) in
>   XGMAC_MTL_ECC_INT_ENABLE (dwxgmac2.h:290).
> - [Medium] stmmac_mac_link_down() and stmmac_mac_link_up() each decide on
>   their own whether to touch the safety hardware, by reading=E2=80=A6
> - [Medium] Memory ECC, data-path parity and FSM parity/timeout are now
>   switched off in stmmac_mac_link_down() before stmmac_mac_set(false),=E2=
=80=A6
> - [Medium] The disable/drain path in dwmac5_safety_feat_config() and
>   dwxgmac3_safety_feat_config() reads MTL_ECC_INT_STATUS,=E2=80=A6
> - [Low] The new XGMAC_RCWE check (MAC_CSR_SW_CTRL bit 0) gates the write-
>   back only for XGMAC_MAC_DPP_FSM_INT_STATUS, in=E2=80=A6
>
> --
>
> net: stmmac: fix MAC safety IRQ storm before handler registration
>
> This patch disables and drains the FuSa safety interrupt sources in
> stmmac_hw_setup() before the safety IRQ is requested. Safety features are
> re-enabled from stmmac_mac_link_up() and disabled again in
> stmmac_mac_link_down(). It also reworks the dwmac5 and dwxgmac3
> safety_feat_config callbacks, adds a safety_lock, adds new XGMAC RXF/HDMA
> ECC controls and error table entries, and moves phylink_start() after
> stmmac_request_irq() in __stmmac_open().
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net=
/ethernet/stmicro/stmmac/dwmac5.c
> > index f1bb981cab7cd..36e1de772a1ac 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > @@ -202,8 +202,45 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr=
, unsigned int asp,
> >       if (!asp)
> >               return -EINVAL;
> >
> > -     if (!safety_feat_cfg)
> > +     if (safety_feat_cfg) {
> > +             /* 1. Disable and drain ECC interrupt sources */
> > +             writel(0x0, ioaddr + MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + DMA_ECC_INT_ENABLE);
>
> [Severity: Medium]
> The commit message says the mask-and-drain happens "when called with a
> zeroed safety_cfg". Is that accurate?
>
> This block runs for any non-NULL safety_feat_cfg. The all-zero check
> further down only decides whether to return early afterwards. The
> if (safety_cfg) block in dwxgmac3_safety_feat_config() works the same way=
.
>
Commit message need to be updated. Any non-NULL safety_feat_cfg will
do the disable and drain firstly.

> dwmac-intel.c, dwmac-mediatek.c and stmmac_pci.c all set
> plat->safety_feat_cfg. On those platforms every
> stmmac_mac_link_up()->stmmac_safety_feat_configuration(priv, true) call
> first zeroes the interrupt enables. It then clears the MTL/DMA ECC and MA=
C
> DPP/FSM status by writing the values back, and only then re-enables.
>
> Can errors latched at that moment be discarded without being logged or
> counted?
>
Per XGMAC propramming sequence guidance, FUSA should be enabled only
after link is UP, fusa erros happened in link down should be ignored.

> The meaning of a zero field also changes. In dwmac5 a zero field used to
> mean "do not enable" and left the hardware alone. Now TSOEE, MRXPEE,
> MESTEE, MRXEE, MTXEE, PRTYEN, TMOUTEN, EPSI and EDPP are actively cleared=
.
> For example, dwmac-intel sets edpp, prtyen and tmouten to 0, and mrxpee t=
o
> 0 on some SKUs:
>
> drivers/net/ethernet/stmicro/stmmac/dwmac-intel.c:
>         plat->safety_feat_cfg->edpp =3D 0;
>
> dwxgmac3_safety_feat_config() also starts honouring safety_cfg fields,
> which it ignored before.
>
> Could the commit message describe these semantics accurately?
>
Yes, wiil add.

> > +
> > +             value =3D readl(ioaddr + MTL_ECC_CONTROL);
> > +             value &=3D ~(TSOEE | MRXPEE | MESTEE | MRXEE | MTXEE);
> > +             writel(value, ioaddr + MTL_ECC_CONTROL);
> > +
> > +             value =3D readl(ioaddr + MTL_ECC_INT_STATUS);
> > +             writel(value, ioaddr + MTL_ECC_INT_STATUS);
> > +
> > +             value =3D readl(ioaddr + DMA_ECC_INT_STATUS);
> > +             writel(value, ioaddr + DMA_ECC_INT_STATUS);
> > +
> > +             /* 2. Disable FSM parity/timeout and DPP */
> > +             if (asp > 0x1) {
> > +                     value =3D readl(ioaddr + MAC_FSM_CONTROL);
> > +                     value &=3D ~(PRTYEN | TMOUTEN);
> > +                     writel(value, ioaddr + MAC_FSM_CONTROL);
> > +
> > +                     value =3D readl(ioaddr + MTL_DPP_CONTROL);
> > +                     value &=3D ~(EPSI | EDPP);
> > +                     writel(value, ioaddr + MTL_DPP_CONTROL);
> > +
> > +                     value =3D readl(ioaddr + MAC_DPP_FSM_INT_STATUS);
> > +                     writel(value, ioaddr + MAC_DPP_FSM_INT_STATUS);
>
> [Severity: Medium]
> This drain clears MTL_ECC_INT_STATUS, DMA_ECC_INT_STATUS and
> MAC_DPP_FSM_INT_STATUS by writing back what it reads. It does not go
> through the safety_feat_irq_status() callback, so nothing is logged, ssta=
ts
> is not updated and stmmac_global_err() is not called. The XGMAC version
> does the same for XGMAC_MTL_ECC_INT_STATUS, XGMAC_DMA_ECC_INT_STATUS,
> XGMAC_MAC_DPP_FSM_INT_STATUS and XGMAC_DMA_DPP_INT_STATUS.
>
> That seems fine in stmmac_hw_setup() before request_irq(). However, the
> same sequence now also runs at runtime:
>
>   - from stmmac_mac_link_down() on every link down
>   - on every link up when plat->safety_feat_cfg is non-NULL
>
> What happens if an uncorrectable ECC, DPP or FSM error has latched and th=
e
> safety IRQ is raised, but the handler is waiting on safety_lock on anothe=
r
> CPU, or is a pending threaded handler on PREEMPT_RT?
>
> CPU1                                   CPU2
> stmmac_mac_link_down()
>   spin_lock_irqsave(&priv->safety_lock)
>   drain clears status
>                                        stmmac_safety_feat_interrupt()
>                                          spin_lock(&priv->safety_lock)
>   spin_unlock_irqrestore()
>                                          irq_status sees a clear summary
>                                          returns 0, no stmmac_global_err(=
)
>
> Would the uncorrectable error be lost and the recovery reset never happen=
?
>
> > +             }
> > +
>
There is no safety_lock in v7 now.

> [ ... ]
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/n=
et/ethernet/stmicro/stmmac/dwxgmac2.h
> > index f8ab347f7b5b9..c7bb4d3d215cb 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > @@ -274,10 +274,20 @@
>
> [ ... ]
>
> >  #define XGMAC_MTL_ECC_INT_ENABLE     0x000010c8
> > +#define XGMAC_RXFCEIE                        BIT(16)
> >  #define XGMAC_RPCEIE                 BIT(12)
> >  #define XGMAC_ECEIE                  BIT(8)
> >  #define XGMAC_RXCEIE                 BIT(4)
>
> [Severity: Medium]
> Is BIT(16) the right position for the RXF correctable error interrupt
> enable?
>
> The new dwxgmac3_mtl_errors[] entries put the SGF GCL correctable error a=
t
> bit 16 and the MAC RXF correctable error at bit 20:
>
>         { true, "SCES", "MTL SGF GCL Memory Correctable Error" }, /* 16 *=
/
>         ...
>         { true, "RXFCES", "MAC RXF Memory Correctable Error" }, /* 20 */
>
> The existing enables follow the 4-bits-per-memory status layout:
>
>   TXCEIE BIT(0)  / TXCES bit 0
>   RXCEIE BIT(4)  / RXCES bit 4
>   ECEIE  BIT(8)  / ECES bit 8
>   RPCEIE BIT(12) / RPCES bit 12
>
> By that layout the RXF enable would be BIT(20).
>
> No XGMAC platform passes a safety_feat_cfg. So dwxgmac3_safety_feat_confi=
g()
> uses all_safety_feats with mrxfee =3D 1 and sets BIT(16) on every XGMAC3
> device.
>
> Would this enable SGF GCL correctable error interrupts, which were never
> enabled before? Meanwhile RXF correctable errors would latch in status bi=
t
> 20 without raising an interrupt. The define and the table can't both be
> right.
>
The MTL_ECC_INTERRUPT_ENABLE and MTL_ECC_INTERRUPT_STATUS registers have
different bit layouts, so the bit positions are not 1:1 between the two.
Per the XGMAC databook:
  MTL_ECC_INTERRUPT_ENABLE (0x10C8):
    bit 16: RXFCEIE - RXF Memory Correctable Error Interrupt Enable
    bit  8: GCEIE   - GCL memory Correctable Error Interrupt Enable
                      (covers both GCES and SCES in the status register)

  MTL_ECC_INTERRUPT_STATUS (0x10CC):
    bit 20: RXFCES  - MAC RXF Memory Correctable Error Status
    bit 16: SCES    - MTL SGF GCL Memory Correctable Error Status
                      (triggered when SCES and GCEIE are both set)

XGMAC_RXFCEIE =3D BIT(16) is the correct enable bit for RXF correctable
error interrupts per the hardware spec.
The bit indices in dwxgmac3_mtl_errors[] correspond to MTL_ECC_INTERRUPT_
STATUS bit positions, not to MTL_ECC_INTERRUPT_ENABLE positions.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index c43e8c597a09c..845037d972493 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > @@ -684,10 +684,12 @@ static void dwxgmac3_handle_mac_err(struct net_de=
vice *ndev,
> >                                   void __iomem *ioaddr, bool correctabl=
e,
> >                                   struct stmmac_safety_stats *stats)
> >  {
> > +     bool w1c =3D !!(readl(ioaddr + XGMAC_MAC_CSR_SW_CTRL) & XGMAC_RCW=
E);
> >       u32 value;
> >
> >       value =3D readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
> > -     writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
> > +     if (w1c)
> > +             writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
>
> [Severity: Low]
> Is this RCWE check part of the storm fix, or a separate change? The commi=
t
> message lists it but gives no reason.
>
> The gating only covers XGMAC_MAC_DPP_FSM_INT_STATUS. Three other status
> registers are still written back unconditionally:
>
>   - XGMAC_MTL_ECC_INT_STATUS
>   - XGMAC_DMA_ECC_INT_STATUS
>   - XGMAC_DMA_DPP_INT_STATUS
>
> That happens in dwxgmac3_handle_mtl_err(), dwxgmac3_handle_dma_err() and
> the new drain block.
>
> On dwmac5, dwmac5_handle_mac_err() and the new drain block in
> dwmac5_safety_feat_config() also still write MAC_DPP_FSM_INT_STATUS back
> unconditionally.
>
> Should this be consistent across registers and cores? If not, could the
> commit message explain why only this register needs it?
>
For XGMAC:
MAC_DPP_FSM_INTERRUPT_STATUS - databook  clearly says: clear method
depends on RCWE bit in MAC_CSR_SW_Ctrl register.RCWE=3D1: W1C, RCWE=3D0:
ROC
DMA_DPP_INT_STATUS, databook  clearly says error is cleared when
written to 1 which does not depends on RCWE.
MTL_ECC_INT_STATUS/DMA_ECC_INT_STATUS, databook  does not mention if
it depends on RCWE or not, so keep the behavior unchanged.

For dwmac5:
MTL_ECC_INT_STATUS - databook does not mention if it depends on RCWE,
so keep the behavior unchanged
DMA_ECC_INT_STATUS  - databook does not mention if it depends on RCWE,
so keep the behavior unchanged
MAC_DPP_FSM_INT_STATUS -  databook does not mention if it depends on
RCWE, so keep the behavior unchanged

> >
> >       dwxgmac3_log_error(ndev, value, correctable, "MAC",
> >                          dwxgmac3_mac_errors, STAT_OFF(mac_errors), sta=
ts);
> > @@ -710,13 +712,13 @@ static const struct dwxgmac3_error_desc dwxgmac3_=
mtl_errors[32]=3D {
> >       { true, "RPAMS", "MTL RX Parser Memory Address Mismatch Error" },
> >       { true, "RPUES", "MTL RX Parser Memory Error" },
> >       { false, "UNKNOWN", "Unknown Error" }, /* 15 */
> > -     { false, "UNKNOWN", "Unknown Error" }, /* 16 */
> > -     { false, "UNKNOWN", "Unknown Error" }, /* 17 */
> > -     { false, "UNKNOWN", "Unknown Error" }, /* 18 */
> > +     { true, "SCES", "MTL SGF GCL Memory Correctable Error" }, /* 16 *=
/
> > +     { true, "SAMS", "MTL SGF GCL Memory Address Mismatch Error" }, /*=
 17 */
> > +     { true, "SUES", "MTL SGF GCL Memory Uncorrectable Error" }, /* 18=
 */
> >       { false, "UNKNOWN", "Unknown Error" }, /* 19 */
> > -     { false, "UNKNOWN", "Unknown Error" }, /* 20 */
> > -     { false, "UNKNOWN", "Unknown Error" }, /* 21 */
> > -     { false, "UNKNOWN", "Unknown Error" }, /* 22 */
> > +     { true, "RXFCES", "MAC RXF Memory Correctable Error" }, /* 20 */
> > +     { true, "RXFAMS", "MAC RXF Memory Address Mismatch Error" }, /* 2=
1 */
> > +     { true, "RXFUES", "MAC RXF Memory Uncorrectable Error" }, /* 22 *=
/
>
> [Severity: Medium]
> The commit message only mentions "a new RXFCES ethtool -S counter". Six
> entries change from valid =3D false to valid =3D true here: SCES, SAMS, S=
UES,
> RXFCES, RXFAMS and RXFUES.
>
> dwxgmac3_safety_feat_dump() returns 0 when .valid is true. So
> stmmac_get_strings() and the counters would now emit six new ethtool -S
> entries on XGMAC cores with ASP. The commit message doesn't mention the
> SGF GCL group at all.
>
Six new entries are already mentioned in the commit message including
the SCES/SUES which corresponding to the SGF GCL group.

> The patch also adds:
>
>   - MAC RXF and HDMA ECC checker control
>   - the RXFCEIE interrupt
>   - two new fields in include/linux/stmmac.h: mrxfee, and hdmaee, which
>     the commit message doesn't mention
>   - the RCWE write-back gating
>
> This carries a Fixes: tag. Would it be better to split the IRQ ordering
> fix from these additions?
>
Would need maintainers' comments if this split is really needed.

> [ ... ]
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 39a65e9753ab9..6efbec85b8ed9 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -1085,11 +1085,39 @@ static int stmmac_mac_finish(struct phylink_con=
fig *config, unsigned int mode,
>
> [ ... ]
>
> >  static void stmmac_mac_link_down(struct phylink_config *config,
> >                                unsigned int mode, phy_interface_t inter=
face)
> >  {
> >       struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev))=
;
> >
> > +     if (!stmmac_xdp_is_enabled(priv))
> > +             stmmac_safety_feat_configuration(priv, false);
> > +
> >       stmmac_mac_set(priv, priv->ioaddr, false);
>
> [Severity: Medium]
> Memory ECC, data path parity and FSM parity/timeout are now switched off
> here before stmmac_mac_set(false). The DMA channels started in
> stmmac_hw_setup() are still running at this point.
>
> They are switched back on at the end of stmmac_mac_link_up(). By then
> stmmac_mac_set(priv, priv->ioaddr, true) has already re-enabled MAC Rx/Tx=
.
>
> On dwmac5 the MTL_ECC_CONTROL bits enable ECC itself, and EDPP/EPSI contr=
ol
> data path parity. On XGMAC, XGMAC_DPP_DISABLE is set here and cleared aga=
in
> on link up.
>
> Can frames pushed into the MTL FIFO while protection is off fail the chec=
ks
> once the checkers are re-armed with traffic flowing? If so, the error wou=
ld
> go through stmmac_safety_feat_interrupt()->stmmac_global_err() and trigge=
r
> a full reset, possibly on every link flap under load.
>
Per the databook, e.g.: RXFCEIE:
When set to 1, generates an interrupt when an correctable error is
detected at RXF Memory interface. It is indicated in RXFCES status bit
of MTL_ECC_Interrupt_Status register. When set to 0, this event does
not generate an interrupt.
This means disabling safety features only masks interrupt reporting =E2=80=
=94
ECC detection hardware itself continues to operate on the data path.
So this concern is not a valid issue.

> The old code programmed protection once, before stmmac_mac_set(true) and
> stmmac_start_all_dma().
>
> >       if (priv->dma_cap.eee)
> >               stmmac_set_eee_pls(priv, priv->hw, false);
> > @@ -1199,6 +1227,9 @@ static void stmmac_mac_link_up(struct phylink_con=
fig *config,
> >
> >       if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
> >               stmmac_hwtstamp_correct_latency(priv, priv);
> > +
> > +     if (!stmmac_xdp_is_enabled(priv))
> > +             stmmac_safety_feat_configuration(priv, true);
> >  }
>
> [Severity: High]
> With an XDP program attached, do the safety features ever get re-enabled?
>
> stmmac_hw_setup() now always calls stmmac_safety_feat_configuration(priv,
> false). That clears all ECC, FSM parity/timeout and DPP enables, plus the=
ir
> interrupt enables.
>
> This call in stmmac_mac_link_up() is the only one that turns them back on=
.
> It is skipped whenever priv->xdp_prog is set. Before this patch,
> stmmac_hw_setup() enabled them whatever the XDP state.
>
> Some ways to reach this:
>
>   Attach XDP while the interface is down, then bring it up:
>     __stmmac_open()->stmmac_hw_setup()       disables
>     phylink_start()->stmmac_mac_link_up()    skips the enable
>
>   Suspend and resume with XDP attached:
>     stmmac_resume()->stmmac_hw_setup()       disables
>     phylink_resume()->stmmac_mac_link_up()   skips the enable
>
>   A safety error calls stmmac_global_err() and the reset subtask reopens
>   the device, with the same result.
>
> Detaching XDP afterwards doesn't restore them either.
> stmmac_xdp_set_prog()->stmmac_xdp_release()/stmmac_xdp_open() never calls
> stmmac_hw_setup() or the safety configuration, and phylink sees no link
> change. The features only come back after a later link flap with no XDP
> program attached.
>
> The matching guard in stmmac_mac_link_down() also means the new link down
> suppression does nothing while XDP is attached.
>
> What is the reason for gating these calls on XDP? The commit message
> doesn't mention it.
>
After further investigation, this guard should be removed, it doesn
not add any regression to XDP path.

> [Severity: Medium]
> This is the same root cause, reached a different way.
> stmmac_mac_link_down() and stmmac_mac_link_up() each read priv->xdp_prog
> on their own, with no locking. Both run from phylink_resolve() under
> pl->state_mutex but not RTNL. stmmac_xdp_set_prog() changes priv->xdp_pro=
g
> with xchg() under RTNL only.
>
> Can the pair get unbalanced through ordinary ordering?
>
>   link goes down, no XDP          link_down disables and drains
>   XDP attached while link down    stmmac_xdp_open() does no safety config
>   link comes up                   link_up sees XDP, skips the enable
>
> The link would then be up and passing traffic with every FuSa ECC, parity
> and timeout feature masked.
>
> The reverse order also breaks the pairing: link_down is skipped with XDP
> attached, XDP is detached, then link_up enables without draining.
>
Yes, this is the true issue, the guard must be removed.

> [ ... ]
>
> > @@ -3734,8 +3759,10 @@ static int stmmac_hw_setup(struct net_device *de=
v)
> >                       return ret;
> >       }
> >
> > -     /* Initialize Safety Features */
> > -     stmmac_safety_feat_configuration(priv);
> > +     /* Disable and drain FuSa HW before IRQ registration to prevent
> > +      * a default-enabled safety IRQ storm during request_irq().
> > +      */
> > +     stmmac_safety_feat_configuration(priv, false);
>
> [Severity: Medium]
> This disable and drain only covers paths that go through stmmac_hw_setup(=
).
> Can the same storm still happen when XDP is toggled on a running interfac=
e?
>
> stmmac_xdp_set_prog()
>   stmmac_xdp_release()
>     stmmac_free_irq(dev, REQ_IRQ_ERR_ALL, 0);
>     stmmac_stop_all_dma(priv);
>     free_dma_desc_resources(priv, &priv->dma_conf);
>     stmmac_mac_set(priv, priv->ioaddr, false);
>   stmmac_xdp_open()
>     ...
>     stmmac_mac_set(priv, priv->ioaddr, true);
>     stmmac_start_all_dma(priv);
>     ret =3D stmmac_request_irq(dev);
>
> The hardware safety sources stay enabled across this sequence. Nothing
> calls stmmac_safety_feat_configuration(priv, false) or drains the MTL/DMA
> ECC and DPP/FSM status before stmmac_request_irq().
>
> Any safety status latched between free_irq and request_irq would still be
> pending when the handler is registered again. Isn't that the condition th=
e
> commit message describes as causing the storm?
>
This is a pre-existing issue for XDP path, this patch will not cover
it, a separate patch may needed to address this issue.

pw-bot: cr
Best Regards,
Hongmei Xu
> >
> >       ret =3D stmmac_rx_ipc(priv, priv->hw);
> >       if (!ret) {
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e%40oss.qualcomm.com

