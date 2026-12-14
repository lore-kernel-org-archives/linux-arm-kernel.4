Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54866606A331
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wkMknMOl;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUw1wBfs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eK+Nv7tR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8rrFWisSwV6/jOsCJKgsyaNYgOwmNdIYlszao8j5qlI=; b=wkMknMOlpQcTC7
	vn8FInJB3uKyyZS+ermtSul1Bbx6syme9gANG1pkAliceTiNR0Xhe/M/QnD9cukWYYzuRKc1j6N3+
	4kxGGCqMz2ZamwISJppOtEoTDNFOA1GSZ3Ox2l4dS03yPKM/j9isjL27F+OJEtsYr4ZmF5xdxSYAg
	PwwRnKTl6OvIMyGfmh7ArU3N6tIqnGZq84+9FUTL8BlW2bJdV8MRAaRLbFYI0DCxyFKHaGY2ZwCoC
	nTmjWo3HbnCyZ6Sa9ATV7cptmzeK80qDpU0wdNNsQHycRm96a4fIbpqvnDEoTFGOqHnRg6WgzU8fr
	xTnRRxBx9rh0UOibrcAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8kR-000000089wN-18mD;
	Mon, 14 Dec 2026 16:17:59 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8kO-000000089v5-43HV
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:17:58 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAmP22657727
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 16:17:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8rrFWisSwV6/jOsCJKgsyaNYgOwmNdIYlszao8j5qlI=; b=QUw1wBfsD7c05Zgy
	sHE7U9OV0YelO67Ref9PiveBwAURZw7Y7Oc4dwKE7DjLJQJMvlNnwb3Hy8yVN1y7
	4N/pKTuIUuhkQTiQoC8VAwqgSUP0Bz/OuKgcAGwdWwP0OZVM1lrs4mEwIH/lxnja
	Q+13IHXt9nHX/Vs1eLadGaws0acZkNMKzySyBESEOc88df5hEB02BgC90Ev/rDxz
	kJSe96JVxWlY0IyECxvRr1Kuom0REiaVzlLmfvts2fQCyAWiFAIHGgOdfasZI3pc
	pUQuygXB6cXUo6JBexXD7wIdyC9/5O1itzknmp3W6WeGph54pekilUIlBU5Jx1Kf
	6hIKiw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw1y25-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 16:17:56 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0717e54b0so34131775ad.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 08:17:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265076; cv=none;
        d=google.com; s=arc-20260327;
        b=aXhsy2Hkk4ixm3FVkHK3XZdLOqh3FNiKP4cy6Yh3fsNtuHsxOC3wor19goVWEuQBSM
         hp9FVTeGa5JlJOYcI8teJj+89ZTwe0J8ugRy61WaEOoRF1wBvGmJvFDGq9Ea68kxW9qI
         z1pmsgqq1SljMezD78maS0CWISQP8ZQYZr87m/IwM2n45AR/9y+oOL2IJtrB381EuEFK
         yg5abtqukXTbtONgSOV7mDUhp2X5MMmSK1r9Vksgsos9H+LdhwhA536HUEIIUh3+quRv
         tGJcydMhJKtM0po9XNLbT9OVMyKz57gOIRc/tfFQToOLfFuGIyCFQZd8Gv0w5pqaqtoP
         iWSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8rrFWisSwV6/jOsCJKgsyaNYgOwmNdIYlszao8j5qlI=;
        fh=ByDkiPWOoQ4TOsMQ49hrOnA+cBRCfjy0Gt3PkdBXBf8=;
        b=LHT4JJ1BRbflkVnRvs2lv+m12VKrC6LbthTBDB0y3qI5CQJCretdcGKb8mWvDhOfk4
         gSaRyWoB/MIzctroblL4GNlCtuflWYuQAl1Suf6ad93/JX1lXgceFGqQjufVO6a/KKhR
         6btimrWEIibwlVTiLK/Z7MgGWOJ30BdfQzB1VHwapdn+ce1qeegPDjXL5KjhZ/p6A9ql
         Jpir0ok8rjZfal1L3MP+faQJpichTubbP3caj0mnJ3MVXsyyFKmLMsR1C5uIabvgsOso
         eeqTJKdAgJBbTNdgJAVkp+qmcmNDLqjudsjDzWkgmf1uvg5yRDGAN3aIyQC6qhIYE0v9
         /DkA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265076; x=1797869876; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8rrFWisSwV6/jOsCJKgsyaNYgOwmNdIYlszao8j5qlI=;
        b=eK+Nv7tRTWahedmlB2Im5vL8btkykaefQF9rJPNlBOZup0nnEIvQzd5XJMH/5tVuDn
         i/T8XL5epFonBrZ1qbIvvsYu61zcyq7wELZ6/sBOBHqL/rlNYeKISYUf4mw7Tmm9TDIR
         UPqDbf55Uz4WyJjsGDTVhHoDGZrXqIQyJDQPaD7R39yX+im1v3OO+CU+qHbEOQ3SnDNi
         oxs/uc3bk8UKe49zAEAYD5id5KAj/uYHXVOJ/xy4VpCf1/yDv5jH9Zs3e2UbZFYtEys8
         T87gjE31yZqvboact81BF57ZP2yV2hgqn3J46Os9avHo0UwHUAKc2GU7ORLbddkFf9+H
         OVkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265076; x=1797869876;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8rrFWisSwV6/jOsCJKgsyaNYgOwmNdIYlszao8j5qlI=;
        b=fsXOpmrT49fgIc7cwIvbqOj0AVjg16WiFVTk7T6OWb7tcbfTJOHTfx+7WCQMbmNf8H
         1D0cVlpgIX1biL1CrMR/e+OQSGLD2yDKpaPnxe5/0sCQrCvyvocaTGdwBYQopxjL3OE0
         j7+VrnNg8okzM9a+hKdno5FDI03NCO8w05Ck2ay+PvgmAg8fQNlziIi1FA/DjVZvhXHA
         2er7quNPYjnJq3VZVgWunm96wKnjESNzpHKU0i3NjY+CW8rqwJmdy5QY9koZseQHSfL8
         /e2sleHE/ieInbbB2Sor3QW8ved4ZIqdB1iHnXzwJqdr5gdZfPe+6QXyS6gvoVrp6XxW
         1FAA==
X-Forwarded-Encrypted: i=1; AL+hErFWJLxX34mQE9Pggfim780bi1yZL7hZ8f0VHhQuHjAv/z/k8skNasgkjR66HDSc+MOFym4D3ix0VkUcrd/jo7VO@lists.infradead.org
X-Gm-Message-State: AB4q+uH9M7Stb9Ip+3VZ/SZgmtr9KK6x6j/SddOVmfVnXva2QQfJB1hS
	vIBb2YN7dO8Uc1h7kXzgIQ2LzjFz3L7IsBzJgiPiqsWjCTf+Z212SjjdJ+nZRYeABBihFEgN5j0
	POaZdhN87zPrMPjDXcvxa7vFIFk3gq47JihgxU7R1UYm5Nor41y9MKzW8nJupRIUQmxu9UW9Fba
	u4iVoyTk0s8LUaE1W8W6WjHbbNxg6JfjlxyADhIz+J4OHns6DvaX78
X-Gm-Gg: AZFdTZcRNNpYgKMbmMknf+kZ0G0ZoE3IRdMGp9hhXnok9JLXQz8NT+aT7SSfgyuO75R
	56ps/gckgbjvLiMX8CPhn2Ov4mHRkH9zS+JU/lE6ZPY2vCoauOCcsW0DQh8usLGgYxNovvRj+A6
	COLLUwBhQvX/nZ7BomU9woQg3VfyiY5LWz14GR90ZmjzfC2sYbxuoOtejMeYXnZy40K5FN
X-Received: by 2002:a17:90b:3f4c:b0:3a7:b260:9ced with SMTP id 98e67ed59e1d1-3b8ea012902mr5097164a91.58.1797265075686;
        Mon, 14 Dec 2026 08:17:55 -0800 (PST)
X-Received: by 2002:a17:90b:3f4c:b0:3a7:b260:9ced with SMTP id
 98e67ed59e1d1-3b8ea012902mr5097141a91.58.1797265075143; Mon, 14 Dec 2026
 08:17:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126182944.3136900-1-jernej.skrabec@gmail.com>
In-Reply-To: <20261126182944.3136900-1-jernej.skrabec@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:41 +0100
X-Gm-Features: Aa3M54qVp9gz1ahecVg6fWqqlKYUC77iZwxPItqyMAnXRz9QdGQlSi4-O8-v2lU
Message-ID: <CAPx+jO8F3Xb2uK_R-DGaZWtPXTxdsNwjepXoeEzn8r5fmZB3=A@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] mmc: sunxi: preparation for A523 UHS support
To: Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
        Samuel Holland <samuel@sholland.org>,
        Andre Przywara <andre.przywara@arm.com>,
        Anfernee Cao <anferneemelokc5@gmail.com>, linux-mmc@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 5wUuoWD93D47KVoaevUrpuNHb6UBP-52
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b2016b4 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=V8I_DPxh-XBV8yLgCisA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: 5wUuoWD93D47KVoaevUrpuNHb6UBP-52
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX3mE1c3aNDRDN
 bVEOPj5GOzWo2J742zNXkeGMSPFSn9ME8BLLifU5F4lR2FKSCVwqyPiOyvMXNTjMygzfkiRixNN
 zp6dzfuNcxS89BYBvbg2M2QcBi/U0jYd41kEYloNf2t8j0QmwOBsNgX344E/cHewBFZNeq7DsQb
 FCehvWJmTkUoC5p8+t9LtZqlFHgGHjKsrFas9N3kCl2ABDJMRpkQRc5jXt1GsQJsgtRpcp4yrZT
 ivDSM0OeMLlFSNbveLgvQ69TpnA0R/wLFizPzHA7Tb60USRwmBtdQo9bC/Y8BkUNcd0LTes54xy
 IFjjmWAWgnhHEii7ZZmWN5HfKwsxq4j1JGfW1CbSXpCE9bCz7UXmAq1r3k91wkheXGROpdEYh+A
 HdQ21ShAJjAp3T+0JkIzPERjS33pKHYnqECI3y2HI/KoMeag5+kgnqNN3GhpUbfbP3c+mPYS6vI
 ePDq1xKCKlcKSY8GeGQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXzKZdQo/Su0sc
 HNYFx0bIUPqYTisWzcS9yusMYvkBnoKotrMQ+uZd2FS/HhO7+BneJTes+IfUKiaqqYLZr1Od5uS
 fJsbBv5UTsDH62NNEJ/mMh7+8SVF9S8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140064
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_081757_009293_78B3552F 
X-CRM114-Status: GOOD (  20.99  )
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

On Thu, Nov 26, 2026 at 7:30=E2=80=AFPM Jernej Skrabec <jernej.skrabec@gmai=
l.com> wrote:
>
> This series paves the way for SD card UHS-I support on the A523, which
> will follow in a later series together with the A523 clock phases,
> delay-chain tuning and the PF bank supply switch.
>
> It improves the DMA setup and error reporting, which the UHS-I work
> builds upon: a DMA mask matching the shifted IDMA addresses, IDMA
> descriptors built from the mapped DMA segments as the DMA API requires,
> and CRC errors reported as -EILSEQ instead of -ETIMEDOUT, so the MMC
> core can request retuning.
>
> Tested on H3, H6 and H616 SoCs, on multiple boards, including Tanix TX6
> and OrangePi Plus2E.
>
> Changes in v2:
> - dropped patch 1, applied to mmc fixes
> - rebased on mmc next, which now contains the probe error path fix
>   the DMA mask patch depended on
> - Link to v1: https://lore.kernel.org/r/20261103183030.81078-1-jernej.skr=
abec@gmail.com
>
> Best regards,
> Jernej
>
> Jernej Skrabec (3):
>   mmc: sunxi: Set the IDMA DMA mask
>   mmc: sunxi: Build IDMA descriptors from mapped SG list
>   mmc: sunxi: Distinguish CRC and timeout errors
>
>  drivers/mmc/host/sunxi-mmc.c | 116 +++++++++++++++++++++++------------
>  1 file changed, 77 insertions(+), 39 deletions(-)
>
>
> base-commit: 299ac25f5af7cbba27d80e4eaa8f9c703c96b2dc
> --
> 2.43.0
>

The series applied for next, thanks!

Kind regards
Uffe

