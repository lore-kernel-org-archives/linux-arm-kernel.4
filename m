Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74356606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 09:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kq0pXu4R;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HjSajMQ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MPDFELxb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GgIPP2S/f/P/23SqQAJPaZqeskadyoJHXdIW/6CK4zM=; b=Kq0pXu4RxB9wAt
	Iy3z6L4Ud97fwOSAI07UAwz47fKZPvIvrlKUxPrQ2663JwqveOBgKIQXAV58RKw7LaWHqE2tef5YP
	My/i9lY+6Z2lggklDykf4PQIGUu9vynzQ96Yt02IGahTjDOfitUp/mg/4yeZsKsU40V2MKGTxgwAC
	7tm7RftqumQmXWttiDu59Ac4VmVqMyy+ZhY1OIjgeyDI/1oE1XtP/hD5PV91lj8TIKlABRlGL540L
	7wDHWXFz48I7tM4NwQfzSwjfcymaMMIvQJb/pB2L8+jppHmcN0K7hIqeebgQ+/Qr+V919Cvm8zKwS
	r1J4J8TYsnuJRPBe73KQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarxD-00000008gss-3yQH;
	Tue, 08 Dec 2026 09:57:48 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarx5-00000008gqd-37i1
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 09:57:47 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B85urHw956307
	for <linux-arm-kernel@lists.infradead.org>; Tue, 8 Dec 2026 09:57:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GgIPP2S/f/P/23SqQAJPaZqeskadyoJHXdIW/6CK4zM=; b=HjSajMQ7WcilPJpv
	W6i0cilquZI41bFVLJWNkHOsppwttiEYl2fPcg2Vvb3pqVMtsY4AYo+9CXUSZ1Bj
	dl11FI8dwtLu5iVkPrt2maLMtdwkbs3417wEjMxa5yZfOeY9DSbRueblo5Eu3GDz
	egO0t6KOYbq8+2Z4NnTEOkiOiPv3KsAnJGsUG8jKC9Emv54QG1H3ix9Ghons5A4q
	1IrT+aXlVedrSlGsyKSsBeJrzG8851t3i6pxE2mY9ZsiT0F2pmuKEINEMnzi4bPO
	mxpj/h1GvwaSENcwM5gAh1aF0yk5yawcCwKLn0MnQJXbt6QGvRsRuV7FurY9JhnC
	Mk10MA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hctjr6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 09:57:36 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92134f1eb00so60133426d6.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 01:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796723856; x=1797328656; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GgIPP2S/f/P/23SqQAJPaZqeskadyoJHXdIW/6CK4zM=;
        b=MPDFELxbraEozy1o1X1ysGc/f1iQNjLhpR9ifo2vUHKUhge6/HV4LqH7GGUfFq/Onv
         1Y3Kw1RFFh2y6dFPkqKYSQCl8mJ7s51jQRcsZfppsG0ZNb2TakfJraxUz7b9qBsLgNjt
         ZZGZQ1eyDOGCNJOLXluy1CjL7hqZecxJYnkwIgG9Z+Oy32CltA+qtSP3auUbdN9hgHjw
         yMve4wk4OkM+3grg0ITQ4JkIe76Xv9aP17KODuyqtC3lv1UyxweeknLPVl9IMUl3vTwh
         7+TTlsZsMDOD8fTyEArtp42pPMXnjiPJ9ul2nPQeFGyj9qfj3i+bpvhsT99M79aE9Cb7
         dx0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723856; x=1797328656;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GgIPP2S/f/P/23SqQAJPaZqeskadyoJHXdIW/6CK4zM=;
        b=VvVdxUETM2oSdRnY3Pccz5o4GI//VE8MlB+6GHg9lggc/J60URu9VBI8qn6t5btIYZ
         67Y7wTNU7JOPq7jwQRTWMVegI8P0E1G8q59vaeKxJP1ZKVsFp9TXDNkyel7r2+ZyCgYJ
         mCVd/8sGQTkXZOdFBo0QBoCpHq7CeHmiA6IPXujfnkyvU7GtqmIiePtmgIkucE8qt12w
         EtUUa9ZERW3amzIgN1VPUMCr+OVU6AURY6wy2DkGidM6w/k1OIOsqizU7A5qrMMSd2uI
         DF0NB4TuVOaFDzgl37sYGzBhDtG6Ii6FGx/nMn4CzkbKwZbBpIbfeluenzJbUZi+zmHM
         okrw==
X-Forwarded-Encrypted: i=1; AL+hErE0brCK9WbsyvEaX85Efbd7XIXi07dV8SSUD8j3Ia8Qt7bLzf/B6GgpxYUHhWrO5Hla3GzeV4OlemCQyW5F+h8t@lists.infradead.org
X-Gm-Message-State: APuU4Z+/N6zcFh+WPZl/EJA4Ygna32k/WRYshZbOdpbhGfRnWymBxZRM
	cVVe58P/BMqqbu36aXobIx8EHdeDD91Pi+AcJMmgKaQR9BE1CELur69n8H3q7ateSycNm4rxuju
	ifqph5C2/cSbhxCbzbfgu5F4wDmjsSqsRrlUtRj0paEwKo5P3u37rqn9riY9nAzZmniPQuvV1JX
	+o7Q==
X-Gm-Gg: AZFdTZc1xPQTLd5Im58S6CqxKAADSUxyZxow/IsjGbVPfXgAGhWVfKVi+OCAWd5tDs3
	RMrafQv8e5qQV1Dweiij5Mq/5Ipe+ihv8/HqLzYRv77ZmSrvzOzA9BiHkyrtvhebI+kVxMQbrYE
	3qNNoEtufFvd6JhaMAtt0VmNtk3GXRqIXKe2ArTqpgd/YdOe79EwMFXHN7hdrv6JBGXWj2pAo3H
	dCjiPzNpKyiZjqmmZmv/OPT+yROizXqOzKX0FMyIFYxJfFn5JBX4ZZC0WRl5JKrPi2Eg5a1Gs6s
	cu4XBr2fMVt0ooQ9bYfaJ/Sk8TUBcix3FNOLUWXujFjbk7VNrxelAcFhOgrVmlEkyC6WRP9Wa1g
	9+HSF04glADMu2Fizw7MXImBBBuyo2YtHYqdoBidRR2sK0MevqIbtiIBguhiXe7RypLq75zV6wv
	BmN0ezG32jP55viuoGlzdAviyNBVuAebiTArGu9NWVRAMWRaYJoUl8j4kOgWHuqw==
X-Received: by 2002:a05:620a:4142:b0:949:3c50:135 with SMTP id af79cd13be357-94a82de02bamr2038657285a.38.1796723855974;
        Tue, 08 Dec 2026 01:57:35 -0800 (PST)
X-Received: by 2002:a05:620a:4142:b0:949:3c50:135 with SMTP id af79cd13be357-94a82de02bamr2038655085a.38.1796723855441;
        Tue, 08 Dec 2026 01:57:35 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c30220sm59745255e9.7.2026.12.08.01.57.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:57:34 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: linusw@kernel.org, brgl@kernel.org, frank.li@nxp.com,
        s.hauer@pengutronix.de, Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        kernel@pengutronix.de, festevam@gmail.com, shawn.guo@linaro.org,
        grant.likely@secretlab.ca, arnd@arndb.de, linux-gpio@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] gpio: mxs: Fix potential stale handler on probe failure
Date: Tue,  8 Dec 2026 10:57:32 +0100
Message-ID: <179672384954.39517.14462992817116405907.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202125246.182994-1-202300460064@mail.sdu.edu.cn>
References: <20261202125246.182994-1-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b17d490 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Q15vCLe9Tbv3K0dFg_EA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: pRhWNOrcJkqHYgqKfql0_MUQQH5t7pQb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX263+IbO/XKSD
 tq+MutjQEYndBa8QWmnDt2RtrwnXqx/8uE4uewpCs8hzacCY+b9WCt20fJ2UAiO/X+TkN62TIg5
 YRy+5/Dm3zTY3grhPocxusw48B+rDa2Fz6uOOEQmN73CHg9sgTIzsWLHfpNrzveGEcM4TL5J1B5
 p3PBKB22wm8xy7qhun5QavZOzUGR/jClGfB59O4mbw7bsuUkPRqYjKpV5fc0hTynFxFY7Bp8kUt
 HyDTSW0M57/tYZ+Q2SCO+t1pJUrpSc/ObovrYV32J/rWWH7hkAmU7OWwyOPEp2tarzyGphmgWIL
 XU8/apAhbJPws/DXIjWa16YWhIYZHH8VM9boxM9/DO5PoWvJlzQPd4jXn+U281cVa4HkOXHK2J3
 KQ1t79CuXSHuH08qVvvy2Xx1gwsZQuFbGZV1SrRpXXqxCIOLXD1qhy25WV8H/3bdsl5gt7+WXhL
 lxIK8lY4aVFX/IH1ktA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfXzvHZYQwRCKVQ
 97iwh+hvYE3HCuU4cNc9BZ3a0qj0z03BUFUNNj5Qo5JHRjbOfuRShRNUmfmXhP8pkAhn0RIsGWd
 aPP7tKWhJEdqpWAz3sMoIPwkZPbqGxs=
X-Proofpoint-GUID: pRhWNOrcJkqHYgqKfql0_MUQQH5t7pQb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_015739_981209_A473BD91 
X-CRM114-Status: GOOD (  10.37  )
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 02 Dec 2026 20:52:46 +0800, Tian Xuechen wrote:
> The chained handler is installed before GPIO initialization and
> registration can fail. Those failures release the port without clearing
> the handler, leaving its handler data pointing to freed memory.
> 
> Install the handler after the last fallible initialization step.
> 
> 
> [...]

Applied, thanks!

[1/1] gpio: mxs: Fix potential stale handler on probe failure
      https://git.kernel.org/brgl/c/a128cbe5598c25039597e476aca8d35b067c6601

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

