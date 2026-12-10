Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA6DB606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=06FwW9iO;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J4V/vnx5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZxXcBswI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pxcyp/MugJd+FdbbXJ+HnwjDDpLGqnMHKuCA8rmKkvw=; b=06FwW9iOlijfalyAPle9JU5wUa
	dobAsCi55iKnw2QqIazdDn8YxQQMqVlhOtleqGTbyY3wJE1rjzW11LmL1nNXeBNnc7x9ME5YxGsi0
	fxJpBdKZq6lIj6hz1iykRQ4Bs953qw3C1mdHkCRzqnrS2cGwJxgeCLWXrfaUmPcoUsWc8/JMIeGzT
	z2ixsum7VYgw40JB87UbHIag1Au30kOpqGGeFg/ltbaAD9Suu9cnMfG6LCAEJc1D36cevg/cCn9QK
	rUlyPCkFpSC1TB7wAmjsZGs4tT5VtvBzHijojDxKYBWef/IED9XW5ybna3QlJwB4d3vx+5nxyUfiu
	dp3OQgiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbtM-0000000Edba-1C0x;
	Thu, 10 Dec 2026 11:00:52 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbtJ-0000000Edb5-31B6
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:00:50 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7SDd13900661
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:00:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pxcyp/MugJd+FdbbXJ+HnwjD
	DpLGqnMHKuCA8rmKkvw=; b=J4V/vnx5oC1EXuxc9mw7/WUVTZ82VVZtJePd4zX/
	AQgb4p85oRk20UAnEaD9kCUU4nr66kR2hWrQn0+k3BlzNb5herqXihyDhlrzLsLO
	xCQJ13uouZsDBJrBx+OSpSvGc9YHMLr0fyKOMHDqwOg+6KgKVPCtQNBUxjTmo/i/
	8qeKnf3quEw6Wx2YpZH8p/SnOJb/Q8ZNT0dvDNzyQk8zvlFMh4jKhaAd4UZi/9jC
	NWCeDyFphCmRhsXZoCcaKmphe2djgJx2XGD7KGxFnRCDxnjcJw854K96kSGc5x0p
	CpGRvkKfHi4cbgipXTiOPZkqg6neWHZmwKIAveifRPuiYQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjgsfc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:00:48 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e521df962so5932281cf.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900447; x=1797505247; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pxcyp/MugJd+FdbbXJ+HnwjDDpLGqnMHKuCA8rmKkvw=;
        b=ZxXcBswIuvNvx01JSgiENA7V7S84FoVu4epeMSdl622TarYKrAJpc3eVlGPy6G4wQX
         iJTkKsMaclpn078p6COfFPG01rrSRPxUqIcrHzDFpbiGL/Ja/ONt9M6YkFjNGAx/v3Su
         f2vo52bLQ+8ZgXNIGXSK7A/GPHmPkNQxkmVum3Y4GC8w1dafuVVigf+jX/8lbcSR7Hwc
         OVcfQAlRDwzBuvPboKVhSbRtzJM5jk12fa/KwJlLaXcM/uJeLFasNJ0wpzjQpyoXIclF
         BadRfADFN01tXraivz7dKTWW0GoshJSs6zFxeeK5Ff6MJaTyIR4A09DHGPiB1AKJD3If
         ihrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900447; x=1797505247;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pxcyp/MugJd+FdbbXJ+HnwjDDpLGqnMHKuCA8rmKkvw=;
        b=tKw8vKQW8fAPlodbxd1SlhHkRnaqFtQ+rz8V/OQ14bgly7RY1xjlxx8gJVE2jynEuE
         wOAr+S41Tu926QTfrTvQIf5YBpPes3hGN/r+SDho30kvgppUgXAqe/6JqvOLxLVycheP
         e/mgBVBtzKO1VFT74O8e4L4UCUqZafyCMUn//EUobtifO5DxRHIFlzdfaLiaKBnE+dL8
         ulZ9crLY4OsBBKDiVYRsVEQpTQdChPem69A9UL8vtfZTcVUdTvDuyuadYR5p9VVJLPnt
         1KZbaVDKjUAl53D0qg3aSK/WQwLyPFsEKu0scI8SKVdPUC+DbzvgJ3g3eaDL4T530PuI
         4U7g==
X-Forwarded-Encrypted: i=1; AL+hErEks4iNqjBsqB4ATDJvz2dweSMvAyITfgKCH3eKb117ut4XD+iTVJ4uh8PCWQBWJ8pGk3IYBd3HoiaHuxH+J/Zh@lists.infradead.org
X-Gm-Message-State: APuU4Z9akbHDwtuRFvN7boy79XQULTgHgWOEae7vvghfl80enmATdXmc
	kzleTCcT0Kgi5bJFoVgwqDyw/qNvBQrfmrKpvM2Y/VqKPdT2hWQEKIQRi5Mt8vbWbnsA+mZUX5d
	DlLPNAIlGYsDE9k94NElHgYb3n5oWLrp4fHSCY7FhmiiCPofW+lyGybrrdXoB3wtBNpr48Xlr3p
	TZFw==
X-Gm-Gg: AZFdTZeup0NWyQUJlcUsFHB3nAXXFWN74CLS66ZQ2hXqMgj0dbV6vXvHgI2etnz+unD
	Yz1qXoky1+T9YCarYom4ie4pn75o4SKhXteFG6z7Rze9hRpfdQdwAQ8gWJVdOqe9gFDjxG2FTSk
	L9mbXRGPvJWeU5wyRPREeqQsJhQ/ncMQKzwIOdOx9YRp4jCKeCMm8RnmxnfuCSStFpioXRT20Jh
	bhWM+v8U4x2vaNKfNEUD9sr7u4QKOQArpMF37T58L04doYNGR6h/SYRbekZrfq58A3Oc1ZLL+W2
	h08tbD3q/DxeeZlRLTNiiOV98WM2IdQpOjGRQaTMNW8cft84mUv1dH28+7OF9XeIsz/WATDcp2b
	a+tK1h+Hnfox/azYa/z6J2688N3CWh6m+cvvsiEOCaICAkQwrO8D2h38J28qFIQ==
X-Received: by 2002:a05:622a:1393:b0:536:7085:1a7d with SMTP id d75a77b69052e-55e7da3f172mr82946761cf.46.1796900446306;
        Thu, 10 Dec 2026 03:00:46 -0800 (PST)
X-Received: by 2002:a05:622a:1393:b0:536:7085:1a7d with SMTP id d75a77b69052e-55e7da3f172mr82945761cf.46.1796900445424;
        Thu, 10 Dec 2026 03:00:45 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a9041eesm37434815e9.0.2026.12.10.03.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:00:44 -0800 (PST)
Date: Thu, 10 Dec 2026 13:00:42 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: abelvesa@kernel.org, sboyd@kernel.org, matthias.bgg@gmail.com,
        nfraprado@collabora.com, gregkh@linuxfoundation.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, kernel@collabora.com
Subject: Re: [PATCH 1/3] spmi: mtk-pmif: Fix bank register offset calculation
 for RCS irq
Message-ID: <7qfehffqvx4oemej25fmc2gfem6kcqpg3vgsuuhcuddd4jmtmi@capiijv3cnv6>
References: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
 <20261210103440.11083-2-angelogioacchino.delregno@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210103440.11083-2-angelogioacchino.delregno@collabora.com>
X-Proofpoint-GUID: LLcXyPNzFyAHCxSJGfyXhwS_fW45iacK
X-Proofpoint-ORIG-GUID: LLcXyPNzFyAHCxSJGfyXhwS_fW45iacK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX1FWnhEvtJRKm
 iWJa0yBxxZSQ6ZpVvUxwfwmHY86mHAnuITq1cDEpZTZBNcHZMaFjBXCWp03NQ/UxQBTl0DdWwN/
 IcWzt0Etm7DU+Jek8Dp9mpVi/vx/Vi4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX7HzYM7TmQbRv
 SuLkiu3ySqX0/m7BHliplm2pqRPRphiDSL4cmSDL/KZ2qckuyec3CD1XP0DHCYCVaNOso1s+VnR
 ovIPE6vUneyaakNw3Q4sZ/LUkCVmfpSXYUa/K3RCmbwv+6DFKLa8rRe9zug8otXYZGUHtnZPCZi
 iALFYqNy7Vb/sbfhlZ26HdWycvYusGliW/Mhq5PBdpwy1ayptQhZ7UaeiVFxIgjNbMiTrE2Bsw4
 5RfEujeHUc8z+iulHPXppYo8VjE7sugw6tlcWBySQvGSfHxpIUSM6BtFiGAJtkWSA0axTQIp3dY
 U4F+ZFvQxs8x7++x3Fh3GlWcoXLvOVbMDFsyy8xhIiuWVzsnuZP8+5V+m6CKlaa++/7emyR25Ol
 SWKhp1nKuMeulFCGoMZNQm411HaB2oVSy+YWIAnVXucnNZOtU4pvAxYyCElDS1WT5k0H8RyCp48
 JNf+0LuyFWTPVUv2zOQ==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1a8660 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=QX4gbG5DAAAA:8 a=EUspDBNiAAAA:8 a=3wRSdH1P7-4l-LmzfOQA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_030049_873203_78CDA4FA 
X-CRM114-Status: GOOD (  12.62  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-10 11:34:38, AngeloGioacchino Del Regno wrote:
> Each SPMI_SLV_xxx_EINT register holds four interrupt banks, with
> eight interrupts per bank, where one interrupt line is one bit.
> 
> The bank calculation erroneously divided `bit` by 7, but that
> variable is supposed to be [1..8] and not [0..7] as per what the
> find first set function returns.
> 
> Fix the calculation by correctly dividing `bit` by 8.
> 
> Fixes: 078117963b2c ("spmi: mtk-pmif: Add multi-bus support for SPMI 2.0")
> Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

