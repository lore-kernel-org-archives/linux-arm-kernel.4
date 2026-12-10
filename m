Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF00F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rq5dC1tT;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TxYHDAdg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AbEogKzo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TGSXsDM/duWKHAz0pur1ybk39DmTxA/ktggrV1k74Hc=; b=Rq5dC1tTIPHcWIGZ5s5HF18M06
	lcZqxN9TqilpgpSb74xro5i/pb6YYQUYzz7lAIwKv+bh33kCz2psqrfYqlSLX1Z+kIyUOwJ8aVMNL
	fzhfHj6J8NX4RsjvQKAJp6FZSBJCTNhNHKd0k4YswCt9a36jbEsLGhloj63t/krVblkAtXctLLmNJ
	pb51g/j1XjKmxgxEuy0MShhXqj6bUal0O3XP7qCYIvySQ9u/CXHxDEFDkZ81Yop8AKGmcbyXye+Ci
	+MQo0/DbP0byAI1Cs50cmmeGJQgR7EGY+DPmA9ZWG2PO4skIAkWR8sg8u0xhuCdDvVKUHNx2c02Q1
	ZQLlCT4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbxk-0000000Ee2P-2lUm;
	Thu, 10 Dec 2026 11:05:24 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbxi-0000000Ee1h-3P8n
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:05:24 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7NofE097817
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:05:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=TGSXsDM/duWKHAz0pur1ybk3
	9DmTxA/ktggrV1k74Hc=; b=TxYHDAdgZbU/Y0DXvQvj65LD+YKjNOtTuwBlZy9X
	QdSn9aSO/7DzQYYRtMfz7P1EspVXDrGtYkFSE+7tTQwrv9sIDFrBUPCJ+s5pGB5b
	yWz96yMMavkmaoxZi+qK+oTg48c5jkkR1J+8qC/+wIAiCHSuv6Df+llicxisrPaA
	m51HIvTN3KoLSKDYKEpFewpgt7Af4VUQnU+c/qRzPwNCPmVu9CJvQ0g2pUeRupD1
	Bz4bMRgZTqqGH0r48ZpIG43bB1rR1LUK4rElsu3Ls/CHmeNARaStQlNK2SSLcUGQ
	2GTo/Dx5nLPRDuOsJutHcjuxfthlB82mXFKF+qft6FfTzg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnggv3f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:05:21 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc3a482af7so422975137.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900721; x=1797505521; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TGSXsDM/duWKHAz0pur1ybk39DmTxA/ktggrV1k74Hc=;
        b=AbEogKzoI2GIZ+xWMDJ/YxeW4P7rP7qIRAdgdqZy/92zsN6aTJvT1GHVz6o1uqdvMj
         Ylm+6fuEYSxYBXYxNQh7JD+4nu4a+zGzCFKglf1oVwCDu+z3pA77nOgOB7hWtOJHkIAc
         9rkKGMVkU0qov5Y7sN87aMM62pr0ofxG9a0Poo44j9doHXpwxxF6O3GZ30KYwNXfHJfv
         bQVmMVHrJHmQu2oG9CmVureLONFfti25hY8cdpw94XhkF/WtYhEYw49GIfg1UquFmzZ/
         j2POtF+mSAGYFCdOdqU+lGfTg/42Wu1kQren+w7s/6PnW342mO8sHVFGLXY/QHXn3kkZ
         nCIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900721; x=1797505521;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TGSXsDM/duWKHAz0pur1ybk39DmTxA/ktggrV1k74Hc=;
        b=JcI10RmHmclT2/7y7KiNmpyXcx0EyCLONRVK5ZKiYPUXoWeZwQ+9dPnm+X+ZDbiVAR
         0aUzFrlN6eagC3sDyuykDn4vB6s5L440IvnwLsFPnZIZA9kZShLw97eNmFCLAXzXpplz
         +6tAxNK1gcWlCFs/8NQ861TKOUQoycZOw582ovwWVbGhiwY8h8sJyeJlZMH43x8WbyRI
         1IIeagifQTJ12SPQF9sdqVTEvN/SUNImRo+f/7oHV/LcC37LjL2/U+bvLqAnBa/UD+8L
         v2K3nn3FPyWEemLAqZqOqpwzwyShXHlocSoNydr3zRcFNyYlyi19jXiouQRZUJYYUL3B
         OLzQ==
X-Forwarded-Encrypted: i=1; AL+hErEUql2N2JxxHM5AprgJfNtbcTnaS+BJbmODgBvKEfQAPwHyOM96cJ8Oe+BkUEqC+xTiUtDQWgwcTEhdZboMpc5n@lists.infradead.org
X-Gm-Message-State: AB4q+uHKJrGhd6p8NjJh6Yhlv6EuS4SubrSN2rxrPn6GCmcy1VjxLxi/
	8woSz7sOWa17+Thlc5I0QI+X00Rlr8TbB5sA5XjvblDljQ16B7Jrzxd0/F5Q4CUBqBjskgCYBwB
	F40Q9+0chtxFj2Mmg/prq57U+I0iKFwqy7RjGP2B8khYAoZ7LD7Qod93vO0rDqeVkWhz3Hybins
	YigQ==
X-Gm-Gg: AZFdTZdu632x25ANh/gwhsZEsPhIE+cf2/Dr6FDjVDOn5fx1qGY+7e2JjVso0m/tF37
	J0QlV33axxdx+Bj8/2L4qPCOsJAYUYTYvZU2OMUOErsivmN0DE4umHLoItSdYlcex4gge0T1Cwv
	cvApQ5q0+BM1eyAtH6ptyOO60A8qkCeGbb7+dfYdzWHnKfu/dnC7loxCS9i5Mfs8tdZxKAFt7EN
	KrOixgHpawcFdur1esYGT+IJnaSpS3uXCvSVqDECV7M7H6p8SqU1pKSvdSx1mVHmZPiytwNbFBV
	+vg2aCQR7PQkIO5EKZddEc0GkFpRSq5utHNI0jhZ8iTfun/+MW9R9WxKotDEecm6nmmnS6sOjy/
	FKguEhES0eAKtRhbfThTylisgOuMZGYUrReL3tD4dnlc4KkfbuoWbHdWIWxZGVw==
X-Received: by 2002:a05:6102:6cf:b0:7cc:2946:7f80 with SMTP id ada2fe7eead31-7db490b04cbmr3615962137.35.1796900720865;
        Thu, 10 Dec 2026 03:05:20 -0800 (PST)
X-Received: by 2002:a05:6102:6cf:b0:7cc:2946:7f80 with SMTP id ada2fe7eead31-7db490b04cbmr3615932137.35.1796900720286;
        Thu, 10 Dec 2026 03:05:20 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm12415954f8f.59.2026.12.10.03.05.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:05:19 -0800 (PST)
Date: Thu, 10 Dec 2026 13:05:18 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: abelvesa@kernel.org, sboyd@kernel.org, matthias.bgg@gmail.com,
        nfraprado@collabora.com, gregkh@linuxfoundation.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, kernel@collabora.com
Subject: Re: [PATCH 2/3] spmi: mtk-pmif: Convert RCS interrupt to threaded
 nested handler
Message-ID: <5y244aaa46ecxrfy3r5y632fis4lmubq5irtazvtldhj4oziag@iofnmfqdtfid>
References: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
 <20261210103440.11083-3-angelogioacchino.delregno@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210103440.11083-3-angelogioacchino.delregno@collabora.com>
X-Proofpoint-ORIG-GUID: YYH_JnWnD3-2sKf3vH1m4z1wwnfRvRnN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXxwbEoDDQjl3V
 A0T0YBsVDK4KXQf8wBeUo4cNC26yhL1dHj7iRX5LpS5nl0rPCa2ErznyZu7QNapUsXgVZHh741E
 DXRfvFAo5Ou51Sogam5PXp1Bf+I/ciKedm8RTMdtl9ef3tieuC+du86xYCr4mI7v3ipGPb86sq2
 nOi71F4iYMaU7mzkn2/4Nf6NqVdD7BiX+68l04j2cS9lrIoMndTJVVIAuqUf6x765rUapBYlo6H
 kiGOu5FUhUZStKVSjd+vvxXFMUeeiOujMzSOTgP3JcZeme1bDAFxF4Mkw8rSX+Q4ff2H+NjtWoa
 2ucYFAZOAPUFUVZRZwGYiVlfyFsJEygwnfnXGNznXYqTjMdyP6mcLq+/xRWVxqskuD+nP6t6ERp
 aRGYfo5DqkmRV7aJVqQXVbPSvk8+RzjcAO+Nw08/ez4PbZtar9EA3Wc2n+GweLSJr1weS4nQq2E
 36p9Xg7H/CYNFwespRA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX+KUfefVo2Qal
 dgvm69g6b8FyYAKhR3if6YzM5zovI0WGu2y1cUqDEY2IUTQLPBaEZUXVlCP0hm9TZUEoU77ofOx
 z8ILD0S+C4BodS0/Q/sgZ3xZibWSpaY=
X-Proofpoint-GUID: YYH_JnWnD3-2sKf3vH1m4z1wwnfRvRnN
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1a8771 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=QX4gbG5DAAAA:8 a=EUspDBNiAAAA:8 a=g8VevvC8tv5ILSua1cEA:9 a=CjuIK1q_8ugA:10
 a=zZCYzV9kfG8A:10 a=crWF4MFLhNY0qMRaF8an:22 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_030522_966703_E18DD5FD 
X-CRM114-Status: GOOD (  13.44  )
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

On 26-12-10 11:34:39, AngeloGioacchino Del Regno wrote:
> The MediaTek SPMI 2.0 Controller's Request Capable Slave (RCS)
> IRQ serves to dispatch interrupt indications from devices under
> the bus, and those may need to use threaded handlers to avoid
> blocking for too much.
> 
> Convert the RCS interrupt dispatcher to request a threaded IRQ
> by itself both as an improvement to avoid blocking in the second
> level (where the first one is EINT or GIC, and the second one is
> this driver), and for other drivers for devices sitting under
> the SPMI bus to also be able to use threaded interrupts.
> 
> Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

