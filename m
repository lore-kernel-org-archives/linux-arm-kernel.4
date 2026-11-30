Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C83606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xi4XlGE1;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hXRes26s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ddUuIrE3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sRODwAkHyKzKU2fO3/XvqQdTJ56Z4J5PnIE+Taa+CIQ=; b=xi4XlGE1Jj467e
	w2CCgw4wFDm6qFcz0tEjVX0ZkZR9KBCEqww9RU0fhyMPyBbOvqpgCMdiwoMu+si9rbWfMA6y6rbYL
	brg0O55ksZYPs7NDBH9k5XlmHD4lS0phnL5AnlfY2+YyYsfqtd7KbBICmYs2rki4tLucQ6NVtghrs
	/JjvM1LTQ8dJN+1PBkqkbkotazN7FEZiSukvNFk+7QAXYSLeAZ+WBgav88n/5LW9iTsqo04r0TWvs
	882Q+l7j9yjx/rq1VRHa7NZL5k3f1PlparX1i4MTG/iimiFdVEZniNciyglrTNFhmfw1T1tBBVuV5
	8kb1LLx1OdJLtYc6BZwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx60-00000003pxj-2e2w;
	Mon, 30 Nov 2026 08:50:48 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx5y-00000003pwT-07pq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:50:47 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7ahds1461845
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 08:50:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sRODwAkHyKzKU2fO3/XvqQdTJ56Z4J5PnIE+Taa+CIQ=; b=hXRes26sAeR3phW6
	rAK//XEl6Y2HYdb/YJDtSqghxRzuUThhUEnzwT8cUc6Et/9BCHcf+Rjdgcq+k60N
	73AOUMv6uL+1Wlwtn+VPHYM/0K6RlsLbc4Qt4RayezEUH/oilo+GW3voGvFVyVLE
	gI6KaMkjl1wQ58vLN0L/phOoJTwJRb12Yz1XI1bMYR6HGGDZ0Zbp7ilfkCeoH2ey
	/CNIioRnONqLVNt7m/4112pJAt50gM4dBm7y9J7Xqv2XCIgeT1gQKsuJiQwoZKuX
	+k+rZ1yiu9trcC37KPCzieqAjRcp8w5f+vAsyNNFLABboYXFHxcTGcnd2xhGTaZQ
	CWL97w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfr9ju-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 08:50:45 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a37bdbae0so177802285a.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028644; x=1796633444; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sRODwAkHyKzKU2fO3/XvqQdTJ56Z4J5PnIE+Taa+CIQ=;
        b=ddUuIrE3gsLOpayL3bemrJQMUMjFI4yJETzkJwIHzrEKs5uMFK9wrBO1XbPOjDsm0z
         zoz1cP71FHcU26OymjhcjA1oZuYslqP6odIU2QC/CeS00SaIlLAYjn6jOrVcZxOR4J0O
         AlJQs3xU9aWahCcf0gob2Uwywnx2L+tEdiPysBZqB7AYCziNQIdi4sUz+HZp5np8CYID
         CWiVlv2/QZTtqC+ZAL8bWQQTItIxUv+iAC3pfiI0Fao2yocCYAdeJa9/DkhBgkleBLue
         El5DCXKPHf/b9hbFgxxZkz99C8o+cW3KDDzM6UoH3JAYL+/M03pNA0cFoRVsWmZDEf1U
         rHRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028644; x=1796633444;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sRODwAkHyKzKU2fO3/XvqQdTJ56Z4J5PnIE+Taa+CIQ=;
        b=uvgXJH5NzfWXx+STJy4m3LwP2u5r6ZgflgaSw1RtDyToGchuL5J2n1+5yleNXUMFAu
         q1JUhQgdMjgUuXdyQvz1EbDs2AsGaS6oah4Vigtp0OnuFasNKJklvFeWLY/MoQAj0m17
         ZSpFbTPwhk9fpD/Bv6gNH6KcFBKuTE6ZC7BouJvgzsU6USHxV40fxgWuwpif2QkwzfT0
         WBWpiys/bUcC22taC8VSh/Fz4rqVsc/PLfUvSAgxfLDCNHkr4lZaHvf8ih4e6Wlc1AQQ
         BydIKu4yHXCy4t7WSQD5bfFtQ3XqRSRLiGhbxJYoCbyiDp93jedVaw48Z/2lLxmusM6k
         4J9A==
X-Forwarded-Encrypted: i=1; AL+hErHprMKS6YQ0dLjb93ea165sZl/j8XaoY9iJ2LPRptIgKaMaJHfP9xkbIJycSvo/nr1BMk0s8lBBoeqOADCCUWFp@lists.infradead.org
X-Gm-Message-State: APuU4Z8aFfwxxmcK+nOahHnr7QjS3mzvpivYUPpiDgZbV9TYKhNZPn/e
	3FdrThkHyrUMf7a8QBoAONl+vGA+x3yPHbveJztqhf7jbrEv5qfAKWYfzTOO/WGAIcIflarKi2z
	QtTuVBkvZtbMRhbfi8TNQ41chVlWvADnwq/g/9gsXRfPK4FB9vJE+VNW92MI8MIPH4JCeu7lbMC
	ymPQ==
X-Gm-Gg: AZFdTZewNzbXq1eFe5FI0cV72YxqoTrZY+ptC/bl5Z4nZ5BQcnYhuoYsSqjd85BF1Up
	7WX0XjUk+JX67yHw4LnCjfXUDVIUFJo5ihQuZNHuO+0OmqfjRvGrQI/qHMqqVeYYI9+TLVFai/L
	fHTCVm/NWrGrGPwBYD0HBZKcoJ2NQx0bsnHbRuWEKvgKQ0wYruz74XTzlJ5cq0drCubEIdm3Vsd
	iHxIvSL3BpT2S7WuM5ZG+C+7ZTRFf5/oop759HMRF0Xn87dml+ERgTMRjZRG8pU5NuS7rSKF3Qe
	A5KrsCTwonlKrnhH+YxhOHxwecg9CX1zmvPKVC1rJqAav0yGdEpCXfLXoanH4oqQZGWWDBw/KWi
	KcuKlm4LYCr2Uv4+PeZWpxqClYayxOLTIgEiM48LKz35C40dvbuIiEhv3bOR7ryCDk203++XDU+
	JQ55+caYAX7gvGUotjg0tTI4RyIOsM9L1PVTkGE1ZtroRExBqoUOq+Rf/in4aSyw==
X-Received: by 2002:a05:620a:4688:b0:949:b7e9:5d18 with SMTP id af79cd13be357-949ba9c4c88mr6056797585a.16.1796028644043;
        Mon, 30 Nov 2026 00:50:44 -0800 (PST)
X-Received: by 2002:a05:620a:4688:b0:949:b7e9:5d18 with SMTP id af79cd13be357-949ba9c4c88mr6056795685a.16.1796028643595;
        Mon, 30 Nov 2026 00:50:43 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989b3sm63166390f8f.51.2026.11.30.00.50.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:50:42 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Eddie James <eajames@linux.ibm.com>, Ninad Palsule <ninad@linux.ibm.com>,
        Joel Stanley <joel@jms.id.au>,
        Andrew Jeffery <andrew@codeconstruct.com.au>,
        Ryan Chen <ryan_chen@aspeedtech.com>,
        Billy Tsai <billy_tsai@aspeedtech.com>,
        Linus Walleij <linusw@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-fsi@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
        linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org
Subject: Re: [PATCH] fsi: aspeed: drop GPIOD_FLAGS_BIT_NONEXCLUSIVE
Date: Mon, 30 Nov 2026 09:50:40 +0100
Message-ID: <179602863897.5601.10739962559732993185.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261103-fsi-aspeed-gpio-nonexclusive-v1-1-1fb040c59386@oss.qualcomm.com>
References: <20261103-fsi-aspeed-gpio-nonexclusive-v1-1-1fb040c59386@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX+3vRQqe2JfKu
 m27618+j2L1LN839rHHGbXuwmGZd+HI1lzv9Lpy29XwgTj526WbpVG458nzXlOrlDsvckWnsTQc
 fs3aZ2b0Vr1pNcNJbyYsoRhknLYzxJk=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d38e5 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=h9Jg0LL12mwih1ymCTcA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: Vlq6Utln3RuA7PchnJubzMObdzqXHGDB
X-Proofpoint-GUID: Vlq6Utln3RuA7PchnJubzMObdzqXHGDB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfXwbHlg7welxwE
 rvuYMLDRS5DoF3ZaC2halOZtF3DE43ULG4oELZokzpc0EbEa1J2nN8KzCebsciyuFMuuaqTgZm6
 kGLpINCm7VsALz1QOZw7gWeGV6LXzSFmVnsIoGdOL2Tq/HrVLqN8GmZIzEQzJIfVQMbykCwBX19
 RrNK3cceYzYVEloZKiFJ0mzj1+w9bFugB3ZON7nwNKT+G5r9y/lUEC6/I80KfWWE7g7FJDJ62aT
 gTJxU7K+2oCAv0m+EfmfRpAHNXeabIfaDYMDqlX5BMQ0WMxDHUiFkkWmQw9uKl73A+khIEDGxdy
 UQon5qG4zMXdq/3y1wDLtU5VA//vjtfsungowbJdMuD1H5nqvDCHoE5osFzyF40mwoMJt5Hz7yS
 sd2qubrLSOc+YDOqDoGkMPTHzFungi3fxUlusN8dLoaFvnlR8uPa0ED1uHez0i7oHxNd5RV7r2j
 S9haEDG/0R6TGnxIelA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_005046_093858_04B81749 
X-CRM114-Status: GOOD (  13.04  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 03 Nov 2026 14:20:42 +0100, Bartosz Golaszewski wrote:
> There are no users that share fsi-routing-gpios in any of the upstream
> DT sources. Even if there were, the right thing to do would be enable
> HAVE_SHARED_GPIOS for the aspeed platform as this is the preferred way
> of sharing GPIO pins. Don't request the GPIO as non-exclusive as this
> flag is now deprecated and will be removed.
> 
> 
> [...]

Applied, thanks!

[1/1] fsi: aspeed: drop GPIOD_FLAGS_BIT_NONEXCLUSIVE
      https://git.kernel.org/brgl/c/05eb687ea46672020daf27ca7894da46dc15184c

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

