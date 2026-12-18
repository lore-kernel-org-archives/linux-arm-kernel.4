Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED24606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 16:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bbe8KSft;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=O2tibVX0;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OtqllZ28;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YzHCHi+5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=; b=Bbe8KSftclSyNZ
	w6uOu9fkgJCcmJ5Rc7YLOD9wEvPxF1ISMYEzpiJrEjbN9JfDA5gMZNxpDxx8tJ50CCOBKj3g5TKcH
	10T1HIx9w7S7niAFjDhgrEBRVFUK9KElolhvDitYJj+iVMdZ3jhwIBSeoWeER8oFGO7JNuD9OYOJM
	LWOG2GLf3/btabdQa+bE1kNxwGTPeSs0InGxrhOhFNxgRragGi0IWpF6kSiwPSZAD4rnzvTIjMQp5
	KzNVWzEu55IkvvjaN9MEDdM0pq5+mCIkM2ie6/cao2AzhI2LlZ0qBNKSCEnRctlM5yzp7uaXTbEnL
	zOHGjTONtlMBbx9MnEag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaNp-000000031if-1dV8;
	Fri, 18 Dec 2026 16:00:37 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaNn-000000031i6-1jZ1
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 18 Dec 2026 16:00:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=; b=O2tibVX0i9K4zXi8qg5EtpkG+m
	CQbRXdE1wLlwo90C+dswKwKaGHKOnofBimjlx0buy6qxVJ/VNduz5IX1CI6wQqZi5bsIVsqXZ77VQ
	vc7cJDLuqchppQLBZjsvpg3DyC7+v9LP0JgRXS7XPdoH2hK/om+yKX61fG8+h/J9dxplBnWN3gxrc
	u93Rr59VLr2j7efYzMqetdda4ccEOqG83P0dZOHs6rcGnGXGwig4eIGmXF8wNo80cB0lPpcaQ+xoe
	CAPMBwvkQ78aSuK4xGQTECuZIxyk+t8GgD9bsEh3h4CqLJGSSLb0t7mZhGXxrKKhxNzyjXXxC7+8I
	oCBWqJIg==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaNj-00000008m6F-3Fys
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 16:00:34 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFu1jb755662
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 16:00:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=; b=OtqllZ28QEB2j60T
	cgzgxxGz05auzQa1HF0OkBkVXS5Y3/BWq+WEOVAXw5xWyOzx9hihqOVumP6kHLCd
	Y+EUo91UYWFg7fc18Dy+NDIMsn6GN+o3g1UNJqUh/qAu+KXcAIf0H2YEzL4Gsz2w
	ZJyvLsxQ3KQS54I/ms5/KuBQ2UZA6CbFwWwPOUC4bDPTTVmhMC6LcgIVvPKWBWvP
	ajsEi1HqAvip1hO4+GdW+3D6p6++ty4DB6LOp75tzoua32AYavGACH+WJXbUcZi2
	SorRBeMzFMqeFCDZgPf1HIuMOiuegg+wDOZ0b8LAAHCdGy+j8TpDXjz9nckueZCb
	OXSZUg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e0qv9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 16:00:26 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2c0e6653so397246485a.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 08:00:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797609625; cv=none;
        d=google.com; s=arc-20260327;
        b=D6Y+Rrp2qSqerA6oCLoF0lFaYvzVtJ+BV4r35EJrtUT38eWfSDtaqa8zkanSpe8uAh
         NVNa2rQpXl41VgCQSF8KFgVZiUWWwuL95mQHOsECODF1zCorHzmpYTpZm2LPP5lcPcZx
         RiAevrClOzcJw8KApyqb2dt4G15XVA8eqzDwCD2i0h1Zy5gt3a+qmqX9hzppoK2k0a01
         n+0MQHKyzN0CiwjPcxfzRZg8NBcgElyEg8lSs3iR8uBABHcD9o7zLWoX3JYUQ8bcSngY
         GlQMazHoAQTPocft6Gmgbs1I20filzCOYkCLRzsYCd+ZdGGBHJYkLt9NCx9U3x6H/KKp
         R9xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=;
        fh=bfowFFQzFBzIG33gxJbou7VrH/dEdFAG7+wQ1jMA5/4=;
        b=bHoGeau1KImjwVXoJs1/Vu5wllFwrYa52kIGrAlrQr/JnJksKYQEkFprf7PqvdziyZ
         WwUmwvRea2nMAVqMUBeJZKzmuwkRsYyJJfUb1eRQ4owkBNEGA/J50RIP8UbEyWAc/2bN
         bYQHFFRoFN9t8s8NDWlzicLpObA2r7rlkfNyIDUygSaX+aq/jnmTl5cfBHWq4VJ5QdP4
         3ngIGs0O05cbZXlw4ezIjKH+s+JjCmTyLw78p5azpvixyX3hb1aGfbz7Yc2LXXjbUpvB
         NpfDSEioL9EJh38LGQ/YkLZlTQQ/dyFMYjbrrWrxnvSiJ4+WsHvqkjglyGxPQc22IoPZ
         OCow==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797609625; x=1798214425; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=;
        b=YzHCHi+56tsZn7riar0On9mU8WeXZu5YAcWtGp1IM15b+sI8Yi/DOsOtkN55fKyTvA
         9bWeyiL9PXZ4DIkBgtZnzBCI0aGoMk4LkKtLBFshcQKL0on+WgIw/e9XRWyvFaBQSuM/
         W4Q13dK8F/FuQlcvcC0BsuCW3Vx5CTkMFECbVIReBkicq1yRTDQttOBBEtIYpYNHHp3H
         A7ynIRHdVMv8UcwVOzvaxOQbCB6HOexK47gvaOfT4OevPQC+2GOuoeae4Aq32VzRoopC
         EQKAeBv4qNrCpyharbUyVYS9Ua3g9FHykFyTdzcfh63enrlt/hKL/lLYtO5Hpq4GJP/5
         0vBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609625; x=1798214425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=;
        b=JA0O8QD9n+OKk/BGoa4CaNyu4nOAdoasFXf050XmE1agZV8OL+3EH8G6hpccoOu2zX
         sre5637Vs4wP+Afi66GyrA6FAk8phQp4YkYtThaEr13FPL1cKPg4u/o9JZTpQz7vHtvb
         9rpMVyoEJVOUqUkhKI7Kha/L6BoEVEO0fmhyRgdztroifI5Oz+69xkjlSymnKWnhQYBl
         b5j+m1a3AIFpwMjZ8sWLYFsaSCvHc0TNTyB2yP0sVUxAAhr34nczwkvvjygxevVA4buZ
         CgrDOSYIzCSQyx/cJoSM+3/sdQ3Yf0otQfQC6DUf9u/GVl/i4dtndlIodoM0yJUTBydh
         tC5g==
X-Forwarded-Encrypted: i=1; AL+hErE/zEufBFSlnaLVIdV1Fs5gXMhwkEYzHLnl+IPFaBgrBcK1lfJdr+iu9KkBveH9EOOt3lAbIPAWwerceyXUUzHl@lists.infradead.org
X-Gm-Message-State: AB4q+uElqRC97wOZGlZ4l6rrwb3ci3dqPwyTCn64rSAOIJLAlt4hnXsj
	0gPhtodCCQ8ESRd2KTgd7DDTVf7ALDiIKvo3Mrm9g8/LQASsx27d1CTTKEzKjm6gk8IP7lJIYDa
	ZGv1y75JMw4gbN7L795WOlLylWAEetNEhsn9U4+hXV+y6hZjQWYTpQYXlGh24t0JEi/zqzyLHYU
	dZstBvnnXWGk5qsgmDVgfPFlZhN+urWP75ELaXb5s1Kz2bFK3IGYgw
X-Gm-Gg: AZFdTZeztIIVvLA80xgV7ZIR2xGSB+Xe1lEWKXA96je1x50zk0p9MT0WvfeIYdqU5HV
	JpeEdlWTUtP5svizqyMt+Yy0Fzf/zoaIIS6+fYTHpZ8mFRCasWOzMF2YvddI6Qvru1KrzzBLc8P
	DpW3UN4qvkKTKBhQkVtcqeSnWgWZONsD5IABRd+POrUD/kYnKLlYFnqbgXeqZ5dMVekwR+KZc6e
	RfhJTc5Fx0oRVZICYYcN4+H+hswiRbDv+qUr6Uw2ODLEPF/SvZhspOyM7mQtFX2JBLCBoWG1mLI
	GertOKQw8J2Wq335QKgh/YyKvrqZ8SR5Fl7ZnBU=
X-Received: by 2002:a05:620a:294c:b0:949:6d95:f63c with SMTP id af79cd13be357-94f12e8ed94mr1022363185a.56.1797609625080;
        Fri, 18 Dec 2026 08:00:25 -0800 (PST)
X-Received: by 2002:a05:620a:294c:b0:949:6d95:f63c with SMTP id
 af79cd13be357-94f12e8ed94mr1022350785a.56.1797609624413; Fri, 18 Dec 2026
 08:00:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com>
 <20261209-t9xx_driver_v1-v15-3-14d1ca382e75@compal.com> <CAFEp6-0_k21HmvWbGbLCGh6+RfyHb-MuzHf=2P7Ns_X-v-dA6g@mail.gmail.com>
 <90b01206d7754a3aa45c1978cbb45f8c@compal.com>
In-Reply-To: <90b01206d7754a3aa45c1978cbb45f8c@compal.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:00:13 +0100
X-Gm-Features: Aa3M54qH8fVtYXIo2-0QgjZGEPcmJHI2BA6a4qrM2UrNv-ExNXYeXIOdCG3OgD8
Message-ID: <CAFEp6-0whC3MU_c2bFLDrBnU_MgRbQNYMBsscT7VpeW+SbGSnw@mail.gmail.com>
Subject: Re: [PATCH net-next v15 3/6] net: wwan: t9xx: Add control DMA interface
To: "Wu. JackBB (GSM)" <JackBB_Wu@compal.com>
Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Wen-Zhi Huang <wen-zhi.huang@mediatek.com>,
        Shi-Wei Yeh <shi-wei.yeh@mediatek.com>,
        Minano Tseng <Minano.tseng@mediatek.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        "Yu. Robert (GSM)" <robert_yu@compal.com>,
        "Chang. Jeff (GSM)" <Jeff_Chang@compal.com>,
        Eric Dumazet <edumazet@kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
        "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b25589a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=3D83DlupAAAA:8 a=EUspDBNiAAAA:8
 a=BNOLbXI2znTtrP9slawA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
 a=LLo2LcjZcqwTTUQ_I4Ao:22
X-Proofpoint-GUID: Lzfv1ahdulQoPmzTHCVq_lYQmnfKy7IQ
X-Proofpoint-ORIG-GUID: Lzfv1ahdulQoPmzTHCVq_lYQmnfKy7IQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfX4PHR/K2/0YwP
 BMPjygUSOvNIm66MHlf4CmDG8ckbGp46TQsDr667BGVTIqTBmF0Df1wVuZW16XdhK5DRYSCNBSQ
 1o5bMci/ZrcsJh8HxlWVBlwWxl6fMaqLApOj4NUDJy3rGCFUnvwgLO/NPRFOtKqHezBMYe/03dS
 rGG3oH0DabiyYgWLXFBlP8qukdrnDDqFPl72yQl/hNox+n5TyEThpBHY8Fh93hCoJJAu3TSadXF
 AhBOczqXHLe8aE6qiJugSRkFohUicM2PxkFDesbF2ysCLc0YAG8WI4NGSYO3bmxZXmyvXFcPWm2
 5+7uwhyVpXA0I7Dm9CEJUFtPDb6W3fgPJw5RZSkRJ6cpRO8O2v0upqyDh/bJCg8HKQV8j+i+kUq
 ZQ2n9n5Yn9FXTJz2aKFitFp6VkElPunMDEgxj8faR9KY0iv3cREKWPwGWTrtpANo7adh0TVQPby
 wTpWQwb3M2ynrtXxFdg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfX0UDp4MR4Bm+e
 qCVdaWT2EPZ3NknXwC6ydN+ljXzrRETBGFZNDaCJbsu7Dh9GnR8Dp8Om5mcbNGm3t2DAWEmyjdl
 OP0un7YWLl/Gc3k40AGG6wSsLtMuYxM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180063
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_160032_446326_75A4C12F 
X-CRM114-Status: GOOD (  23.54  )
X-Spam-Score: -0.9 (/)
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 2:43=E2=80=AFAM Wu. JackBB (GSM) <JackBB_Wu@compal.=
com> wrote:
>
> On Tue, Dec 15, 2026 at 8:20 PM Loic Poulain <loic.poulain@oss.qualcomm.c=
om> wrote:
> > Took me some time to review this, and overall it looks good. One thing
> > I'm not entirely sure about is the need for the intermediate
> > cldma_hw_regs table to store the register offsets, but maybe you
> > expect some hw variation at some point.
> >
> > Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
>
> Thanks a lot for taking the time to review this.
>
> You are right that the table is not strictly needed today: only one
> chip is supported, so there is only one set of offsets. It comes from an
> earlier design that was meant to cover more than one chip.
>
> I would prefer to keep it for now. It does not change how the driver
> behaves, and it keeps the offsets in one place should a variant with a
> different layout come up. But if you would rather see it removed, please
> let me know and I will do that in the follow-up series.

You can keep it as is.

Regards,
Loic

