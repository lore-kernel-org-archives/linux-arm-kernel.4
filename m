Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB64606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yS0nTJG9;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l3ZUidnY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NX0nC0PT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P672ynRoVDAgCWMkFpkLRTK5j4RKhmwVsnwqpo2E7lU=; b=yS0nTJG9y6+cDs
	Iyng9dIEYEbUrfwgx/wn1R8SyylFFS0X1D3pSpg9wY1FMn+NgQ7QkZSuJIt2S0A07I24LO4FoU8Co
	P6TrkkY15gO2pjksp3ieOTsIoai6blvXZ3RLt4NB1i8gDzRXb8Zm9Gc8vHqtMWwbM8/evyo/EvnHS
	H7tx/JxZDmmnVXIBYWGpqj6+Acdy+5K/cFUkcp5MXopDpT2TqAXna1ARp7LChwZH1W7PDytmzPfpo
	Z/X5goFefRKHmMXBPiA/LYW2KjaNmKNT+ytZk9/nrWsYwG91XggfjIUTBRxaLNW5sp+reRCw4YFc8
	elWccWTn6/AjT+CJPbZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPR9-0000000A6H8-1hA9;
	Tue, 15 Dec 2026 10:07:11 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPR6-0000000A6Gd-2yWd
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:07:09 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5Y3cX4029583
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 10:07:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P672ynRoVDAgCWMkFpkLRTK5j4RKhmwVsnwqpo2E7lU=; b=l3ZUidnY7WSesjlu
	WV7jUzS2cjBoMFz/OJxqALUYh62znGDcyvQOOa2OSJHODDhnviFj8BQ6EpK543fR
	YQlS47eLaKFTa7ao0ROhex50rf+fxTsg3d+Pkb/9Rdmm39gYBr+zOm6QKM7oj8xH
	9Cf6rtMWEmxlxhDu1ayKNDnhKMtFD6iNk1w/TxPZse2GnUUILX/JaEXuAwiyEu0S
	tU50gl4rajQPXwCKHZtvK7LstLUGvmaAgL22smg8EnoSiHIH68UKFtKmFpUSTQlx
	mw4AmsDbphXhINTgfAXQv+OB3FStIik/8Zr7wUvqspG+bGR89gI01Fsq4ik4c8+s
	+pgwuA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0953x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 10:07:08 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9806756ea40so315794241.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:07:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329227; x=1797934027; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P672ynRoVDAgCWMkFpkLRTK5j4RKhmwVsnwqpo2E7lU=;
        b=NX0nC0PTdgEjzNMM3bMpUv3xrCpQZvZwF6AwYu/k7CTLG2JNi6lSz0iZ7/boPiUOdH
         +py5iBVyswEw57V7Braq+9NtlG4xp4BX78bDf7s8dbzx+WNDJRlhWYWPSRZqCjkOHKoU
         TDGb1YJxx3TKe7BEfvOBenXq2XZGacBs+KKEmRjkrBjSbDZRJLYfBeGMnEeZPhzrhuUd
         Ffr0AyGO8uPNLCUe4msdGWK3UdTzcztpWxyu7HDKOq/B0s+6/FXnYAQJgRag6Tus+tph
         9/fXzkS7xTcUzVArnC/JtWTBHsIUVd74zSqNd12HKg9eumwqsV+qDt6cFbTB7MjvXyJK
         +qEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329227; x=1797934027;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P672ynRoVDAgCWMkFpkLRTK5j4RKhmwVsnwqpo2E7lU=;
        b=jqeKX/xhm5OrjPmA6gSfsTSYY0K39LO6BhdCi57h0dQWAzniRjcmFOVHib9NV8pPj5
         UbpWnjnrahyiEutbkQ98mUocL8caHJtmmbUupvn2sqg72+3KuJ33DG2c+7OZarvdxIrh
         Ud58N8rf5rJP/NTjBfNviyxbYV9Nath1qkm+RIVPcKRich1gPY4gHgvJZ616F66M+wA5
         74BkjQ5sOkB6wfd/4wi12dnjWZhH/iKlAunq4SqmORyBosBhWu0lPO8jgk9l3n9SRHVw
         5xxwzsSPoG4jT6q/GVZscq6uutO2XU2AMHe7NPEK2fW67H4rByzNJcylGtN5C+tp4EiM
         l6qw==
X-Forwarded-Encrypted: i=1; AL+hErG8ElCzf1EYHDDOzaIK0wvsnB3WMEz4mGHPaulwwKcLCxlfqI3GOP8WpgqbPRvwgJmjxdhwzWSC9mY6rLF5k1H3@lists.infradead.org
X-Gm-Message-State: AB4q+uGqxosuwzdbcHsb1+ddNP5ChG7sEaGIhOrZN1NPNYUVfZYI2igG
	G81RZWDNIBpgaHForUguO6ofchE7KdD49VjCH+SvwCVbTLCvmgvNRRMX/sEllxkbWG/k/yQffB/
	60WiGLyMt/LOKOh9CnJtfpIgy7YMSoyZK9K1dSqVSHbUbcm4pX/A9jqfsF546iS+2vMTs2RzNKM
	WKRQ==
X-Gm-Gg: AZFdTZdbHD/IzLX2LGRM3+12hOErvSFTIj00ZpfgZWCpRWfEbxBpAP0GFfgvpwlLjfK
	Lz2Ifc6tYqL4UtK1V5yRn0qAZfvqvRfN7sWHcr85WrAasiBr2KEZLNzbh4J5zYhNs6Ert+dO+FX
	/UmfJJll93+XwKDWSCoBx6EwkQUzPHPSOtWkxD0f2bW4pEbEDH1I0pvUdLqxa3cPpNZIbd/6hzX
	GwvLIVYI42+HBDtJKDIt9ZDpE3PM15sx4s5oWDnxLR0m4E4vg1xxjohOvAoFMIMlKhfftoMYbBt
	qRlxvw1vnTWH5omhMR1XTpbfj5W1diJyAhmBFH1wAjal95DJUCkbd3Ehu9B+tFbwiXrauxtISyO
	Izs8rL4Y2vwX4BjrKgxHJs9rKOpKZvaUbRlKpmqFE7wAAmSsBVjQOiy6urAr5YumIhLS2MOwVGR
	SzphCFJnFKHqt9Qy86y4/J0zmpTsKo73G2bKNqu5ntsgsrSOce3YVHAQ8QI1cSa+amJxk3bASg
X-Received: by 2002:a05:6102:14a1:b0:7db:1e51:2732 with SMTP id ada2fe7eead31-7db8e1dcc02mr4350242137.27.1797329227085;
        Tue, 15 Dec 2026 02:07:07 -0800 (PST)
X-Received: by 2002:a05:6102:14a1:b0:7db:1e51:2732 with SMTP id ada2fe7eead31-7db8e1dcc02mr4350235137.27.1797329226728;
        Tue, 15 Dec 2026 02:07:06 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b22sm2570260f8f.13.2026.12.15.02.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:07:05 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jacky Huang <ychuang3@nuvoton.com>,
        Shan-Chun Hung <schung@nuvoton.com>
Subject: Re: [PATCH v4 0/4] gpio: Unify the GPIO controller node check
Date: Tue, 15 Dec 2026 11:07:03 +0100
Message-ID: <179732922036.28335.17257779225243665950.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211173923.1607892-1-andriy.shevchenko@linux.intel.com>
References: <20261211173923.1607892-1-andriy.shevchenko@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX4PrEMyqjSXey
 icK6w7zqJ67TNPpxovlaRbEfvDVpul6IYInzcrUdASBDk7Sz1dVKuWWRVDjAqbGiZKemuyi9H9o
 DofdW5jVO6Bm9x1DAbZEmD8YQ8YNweCzQToFGGbvKfmAEQNSP2o+ZRWqImnia4A7/nCxgXaHCzS
 f4myiD+GnhmyjlLQLM/5Uia0aTNuDoplcjg5GfhTy8xkjEFBP0reY+3FbzjlFCpIuJXLobldPcg
 QibpuV+17/rXbi85tl8ljQea1demCAPTrXh0zXuGp54A2PDcGNlUxP+JrRKIipZNfpFA78wJzJZ
 G+o6oQgZehvjB0MMvesHTFZi3aY0l413lzd60lG9ETWoZpWkaAIBzIGIsyT32kvuzEMjjbs2Ru7
 wfQDLG71+lTINU+y+xdhGPvAfNstPEGH/JAegbCJXDDyAuFQbMM4AqsPO2fAszKC8WY540tTjA1
 TcpSUXlQgYuyaf5KXxQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21114c cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=XCrOjbesM_wkHfyrbAIA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXx325xJvH0K+7
 DwHdiPvx3mfmO0JHA2/jpgAV9JCufwYDbOUuDvWD+5N37XCh7BnRWJQVvTVguGoh2P8PstOGP4I
 ygBXpqiJImODP6PVFWXzyi1zvP6/F/Q=
X-Proofpoint-ORIG-GUID: k7KOn69xCfywxoC7XRZoR0BIbUE097Cv
X-Proofpoint-GUID: k7KOn69xCfywxoC7XRZoR0BIbUE097Cv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_020708_749485_E084B29D 
X-CRM114-Status: GOOD (  11.81  )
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 11 Dec 2026 18:37:25 +0100, Andy Shevchenko wrote:
> There are handful of drivers perform the same check in different variations
> over and over with a potential to make subtle mistakes. Unify the check by
> providing a new helper and convert a few users as an example.
> 
> Changelog v4:
> - made parameter const (Sashiko)
> - followed cleanup.h recommendations (Jonathan, Sashiko)
> 
> [...]

Applied, thanks!

[1/4] gpio: Split fwnode_is_gpiochip() helper
      https://git.kernel.org/brgl/c/c6e4ba665c17edb32e7edf595c084c4fa75e86b6
[2/4] gpio: shared: Replace open coded fwnode_is_gpiochip()
      https://git.kernel.org/brgl/c/ca74577da542216d04b67f725ba83d493fa51ec8
[3/4] pinctrl: ma35: Replace open coded fwnode_is_gpiochip()
      https://git.kernel.org/brgl/c/66cea8567ace49f67471cb3c4f23264129297b75
[4/4] pinctrl: pistachio: Replace open coded fwnode_is_gpiochip()
      https://git.kernel.org/brgl/c/ba2e471fe1e7d8a2ce4f2880f225fae3de0b334c

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

