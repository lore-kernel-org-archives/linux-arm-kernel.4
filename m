Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14648606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KHTonh7D;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T9K26iBu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AYfpjH0y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=beKPb8jY6v0cW25EzZsxrwUMhzdEraH7N+0fKkDSO3o=; b=KHTonh7DjmSbwW
	+3G4VpsZkd3zyPZ7uV1+tBBLAkOvnnRxCXV302W6lcTub8mqQgza04uNfVJOJu8llnOI40rxx+rbN
	DFgASDPQXrFfB4UX3IMpTYyyZO+VsfhLg+7NLbbvdXnhcNnUjBrNtlXkb7kKVvzAfguE0QeV7qb8t
	r9/oQkut6Q8cjfVipi9NZYgIdr8IfLCBeY7ohs1SBT0aXQEs4mjAqGiJXHBKJV/WoTLWUtkeh/Qv5
	wxF+JAXVJIh1rO0F9ElO07udhQkZgxPG/dWvqSl3uUP4Z+TydHNm6ADjRplufSHosbU/8n98TqleU
	RM9WhShO3Yu7LJ5VKcgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiSX-0000000GDik-1kaZ;
	Thu, 10 Dec 2026 18:01:37 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRw-0000000GDN5-0brs
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:01:01 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUDwP1282625
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:00:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	beKPb8jY6v0cW25EzZsxrwUMhzdEraH7N+0fKkDSO3o=; b=T9K26iBuYDU8RTYh
	JR2jrlLvDrJjSyoa/qVTmWyGdCbcXVts7r40jeqKTbLguSmf1/6w1+7vETTKFixR
	oQH7ciuU30HvyR1GzhwO2g7PUsthFx3DNlU7XxSK5KSZ0s5dsWuxcqAWN7wUPH2C
	MOlli/bfmANhqMTGm5mHbGe2bl5hh9TWOBFdA+stAXl+cmXC14KsE2kd0bNRAHxa
	F9kfPx9HE1gHutyTqR8mDYdNlHoUPQWTghr4NcyBN9W4/DRF1onpU0ipd2K2Fxr0
	LIaf28riEdYPhGiE/8XcFqdv9kfPYrKZztO150xnus6N3YFPKqOuPpVkRdR8hmW7
	4bDInw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw169gn6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:00:58 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0578f1d51so34038115ad.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:00:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925658; cv=none;
        d=google.com; s=arc-20260327;
        b=SfoABydoAY8o8O9gjasCqr+xAGnEE2thAJu2qN3OM5CTsU7CFPKQqO0/ytXnWWpIFg
         64JDRlQiHeNHA7wYNJR56wb9QYXJxxDZAQeXWSf5t3DYqtDkjhvQjsiCp0gWRaV2kFt8
         RXxJlEbTAxZFfuYv4R4Sn/IiHEnNOdhfHJikugZ3awBoHut0xVNWDTUQvaSHhLue5oBN
         Cw06rhstiN3HMLTsvk3S1e9cc47ps8+ShlIPCAxbSblGDn6TC12TwxziegoCMJWyzQR4
         YSJnoqdulfADhCDJFfaswLvBgpOFOpEGspF8ZFYTlBE94jN+se3MK51W4WOT/3joGI2p
         GoUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=beKPb8jY6v0cW25EzZsxrwUMhzdEraH7N+0fKkDSO3o=;
        fh=f5wGwXU3IrFIlMYLz/AKGnSzzIzdK62jKLJojone+EE=;
        b=OpWazuYkmA05cAWwUMFC1Jjnwx8NFGscVTWwaRaPyMYRDzwt3VDzmG++k7VkE//jI+
         JhoNoG3l06TjlIZXWbuQQ0+jA9oZA9hSisG35aBgoSOxXMN53FqUUOGj2BuKwi7QOK/A
         5wNFT2fxlNi6PkZ6tvBGGl+d6s20fLRjkvfCpBWkAzcLyB6Tk/DXfSv/UnuMKhpXPByN
         KqZ2H/aKwMexkLwYyIKRbrT6YAwHeWEdmWkz0K8vygsJ5lCiMj0ietDu2fg4cIHQA6aw
         kQc/0fpafCivI1wdAIjb5darkTJJjTqHIxCKzW34XbPzJ1QQG+Qb1powRBtOYkG/DShH
         2N/A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925658; x=1797530458; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=beKPb8jY6v0cW25EzZsxrwUMhzdEraH7N+0fKkDSO3o=;
        b=AYfpjH0ycV4HAH9g7v0E+TzgfhroC+CoPMhOrAtW5aoTXYSeKX2/xRoHhwFMoYiD1X
         w43NIvKpj8QMILQ7cQj51uMVH/fgr+2Zmr3Z5Q9J8CC7y5ZlSeGzQE+LcghTcvqQ2HaE
         tSXHx5XyKmhsHon5DNinhJsoXWHNefC3LvRfv2zsn2dyL3aU2dwlhCA1NUo+QAV6mXAq
         EjgFkPOn1x38AxmCeZ7qSnZWK0CdC4tYRG8MBGEPG663wPKrl7kklRg7G+AU74VHntX0
         033J9B6sq1Psrs0wvv4ieUWPoFqR9k6flrblGtM2qJDBjIMNlKDquKf1kidYKhQyaVxb
         92fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925658; x=1797530458;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=beKPb8jY6v0cW25EzZsxrwUMhzdEraH7N+0fKkDSO3o=;
        b=si/kJlNnR52rbTa3LBbVQ8r6yzM5Zq7TpstZQSUo+Q+smP2eunKdu8gE90Y0ZKBcef
         dfjU0gd5PXC3XHL0kbfmOT4XJIeNVb8UE48ii91E/J10av6F/P/IKjtWkpFZboUiS7Z1
         1dy5QLczjYu6GaKGiAlKrzrbf9la8rySoxD4iGDPzZ/pWDEclM4K1pK/5HGuKTwIupj7
         EOBq8ky43QLH2B45mXX0KrpPJJmpS7+KO5D9nwgEpcKJtbPnnK6ukZLqAQLBgtylzshG
         I1al2UgorKnn9WtGTlxISJhuxoqMFocF9xPJQ9xXfqeKv4Grpo95Q4kLJmDfsAzHrRAY
         oOUQ==
X-Forwarded-Encrypted: i=1; AL+hErFq5LMj94MdwMevNY3quzpk5cEGrBY/60iwhibXdSjd6jg+vGpdpE92fP7r4SPngLUcwA7yr05iFk3dfV7C3mWm@lists.infradead.org
X-Gm-Message-State: AB4q+uGF0es6R/bc211c7QYfCAGujMBDlahra1H+eb9KZEDbzAKM8k0j
	wYdGKKpE1KObfZIhmvGB6p21sOr+uPkdjDgtEnSeyqoTO1OhGpUhSUUZMdyF47FcuomKAM3NBne
	KBHrIqUQIrDb/JjpAoX6CJYq+O2QLcZQetES1vpZoja3JOf46Jv2EPwAT1QNaln7AgJqTIgSStM
	0Dxpu7RKsO6bimpqzwOAlwYIej3W2fvUIH1bUwiGYTHAPd4LMp74Pj
X-Gm-Gg: AZFdTZff1O6+fdundQpZRznKKqGykvqCf85nLnGHOC7vTN2MrmOrQwo2+NbSzYN7/Bl
	iott3qc0saAfCAhdSe04JamyuLTNvp1wYeHtDKMM8LguQGD6Q1gIjQQXVvqD9S6Gd6wzEsdjTSc
	hV2eQSAGLt18oihmNDJqCBempVk4hDO8srTPxREjh7U7NeJbZZ+nnRS4HVEg==
X-Received: by 2002:a17:903:f8d:b0:2f1:950d:f7de with SMTP id d9443c01a7336-2f47b58ad0fmr1902185ad.3.1796925658290;
        Thu, 10 Dec 2026 10:00:58 -0800 (PST)
X-Received: by 2002:a17:903:f8d:b0:2f1:950d:f7de with SMTP id
 d9443c01a7336-2f47b58ad0fmr1901755ad.3.1796925657808; Thu, 10 Dec 2026
 10:00:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127080625.1982574-1-alastair@d-silva.org>
In-Reply-To: <20261127080625.1982574-1-alastair@d-silva.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:44 +0100
X-Gm-Features: Aa3M54opNR8rRFclvGpDPY31RguyvdGmHak88vjL3SNaxm09OybMAZp87xvJYxM
Message-ID: <CAPx+jO-0WPKJdSdvXGcn_9vCtCnNXE7aCACyGGcSKQzua+SQFw@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: sunxi: pck600: Initialize pd->pck in probe
To: "Alastair D'Silva" <alastair@d-silva.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX41UftfPmqbv6
 s9dW7bdCESY89KACBreu/N3XmxJYEUCBeEWeqPKRrVZzLttMSD9L/QTAVhrDFMTeZNCTtitVx8G
 nbNbXMxi8dAzr0IGhYssVeNwKB73vIY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX2FnbwRN5jHK8
 bI0jFRutyqwpNuTRIQT/8d/ERsZ2U1oQxNZE/8zhnPmbzeEP9UvFfybmJobuPEJSSuE4Q0qN1qV
 Hb/XTkrBGhkzkIhxjtA24WHuldtMYjzRNBTc4VjGkGbQvguX3WZvFeq23SI0YwxNs4n/26fGOs4
 R1XhaArni/5CyEoF3o/FF54Yxj1wI5up3RVeA7q4FxXUOpwIuZqqGdCtVIPxmlkRpLbTApseWsY
 thLjo1h295XbFrGWdhKM9rXuSC5CberYvIf0gLEqAU60GkdbvFNpYDxQqhYjbMnWocLmOpdMi4o
 zP7AMY0qVvLPScxex58X3OYpgm2oj6AqmyzhMEve9U7/6sFN7kV45WCcbAgQYXEf5D7bAtnRuIa
 iuRVTonJiNtX8BIBIRHlxmAQAEX2JS5xli25VneXdF+np8LVh7iVIts8M2UaMNHyddag80Mryzr
 kXa+AI6tbUHnYtUPpQg==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1ae8da cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=kA6JbDqgAAAA:8 a=6-Wdi-41rgYYN34n_oMA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=bBOWYmWi5BjVhS_kLNXU:22
X-Proofpoint-GUID: eUw4Vz_xVFEFNAbnroBiawLpRutUUGWn
X-Proofpoint-ORIG-GUID: eUw4Vz_xVFEFNAbnroBiawLpRutUUGWn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_100100_192885_0C996528 
X-CRM114-Status: GOOD (  16.46  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 9:06=E2=80=AFAM Alastair D'Silva <alastair@d-silva.=
org> wrote:
>
> sunxi_pck600_pd_set_power() dereferences pd->pck->dev on timeout.
> sunxi_pck600_probe() never sets pd->pck, causing a NULL dereference.
>
> Assign pd->pck =3D pck during probe.
>
> Fixes: 76e4310115ca ("pmdomain: sunxi: add driver for Allwinner A523's PC=
K-600 power controller")
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/sunxi/sun55i-pck600.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/pmdomain/sunxi/sun55i-pck600.c b/drivers/pmdomain/su=
nxi/sun55i-pck600.c
> index 81c3b18a38a4..46632278b8f4 100644
> --- a/drivers/pmdomain/sunxi/sun55i-pck600.c
> +++ b/drivers/pmdomain/sunxi/sun55i-pck600.c
> @@ -175,6 +175,7 @@ static int sunxi_pck600_probe(struct platform_device =
*pdev)
>                 pd->genpd.power_off =3D sunxi_pck600_power_off;
>                 pd->genpd.power_on =3D sunxi_pck600_power_on;
>                 pd->genpd.flags =3D pd_desc->flags;
> +               pd->pck =3D pck;
>                 pd->base =3D base + PPU_REG_SIZE * i;
>
>                 sunxi_pck600_pd_setup(pd, desc);
> --
> 2.53.0
>

