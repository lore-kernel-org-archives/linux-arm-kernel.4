Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67AE606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 21:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JvETA/wd;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UQWqiU4A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IW5MNW2U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4I39g3xeqZeajRIn0tYZDGMUnEX+he0tULtWI7bFRaM=; b=JvETA/wd29LCLnyZ7ch3BmeexM
	BCAyhobcSUjhTJOp0fmQ/nq49GwCVX/NiasHGqFAVBh6E1uDVdY1bVjEjIK+AaAjBjLZCVz5+F18l
	s85L3rZs4ocWbBDIMjW8DgoFsRHHkMa51WxVbGRMis4gZFW6fMmayYJBZHZnc0ctlqMznCJLT9dNU
	GpxyH3B2sbVfzr/CFN4c9WB1wcUaSPot7EmcoZklzYsMkmjYm+aMBGrFlNuapESdQKxuDE28X8Eth
	gESdpI6c1lbvWxZNGKWv+fQ/T77vIdEAxbsiwYNNWxdWrwplJS1nBy90kxXmvL6ZNLA+dgI/w2BCy
	PuDHrLiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxYS-00000002uEY-3qb4;
	Sat, 05 Dec 2026 21:44:28 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxYP-00000002uE9-12ll
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 21:44:27 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K6IZV1784591
	for <linux-arm-kernel@lists.infradead.org>; Sat, 5 Dec 2026 21:44:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4I39g3xeqZeajRIn0tYZDGMUnEX+he0tULtWI7bFRaM=; b=UQWqiU4AsO65hn2M
	cIj41WMsDerZcg/le3QgLuvA6cEQd62l0eNHyTsEZ95CkTcGRp+tCXfU5Kz8hg/b
	p4M+A8HcLznyONGnOtWdyIio8/HLJKlPq0D58uiwshuqB+TXnsSeRYK5qJ85ILSp
	Xn08BEJuEhWU1F9NWfdeoKJUEepNmmVeof4WG67QOtA99WFar+WIdpGPesbDAB2U
	eVjX1s4o188Zlj9B41jc270Akpwa0YcPDOrXajXb3jomtdVjHDj6cPb1zfKJlTSd
	tbXnDGPzir4GukzsWnA0SJzFTdXhN1L5Eb3n28/kLDZ+qYKVGUOoGx4B/5uacRwk
	PQQgHg==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw8a5vm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 21:44:23 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99063f4065eso314023241.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 13:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796507062; x=1797111862; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4I39g3xeqZeajRIn0tYZDGMUnEX+he0tULtWI7bFRaM=;
        b=IW5MNW2UtoGp5z16HusevomH493lDJnIV1bV7ggYPSNm/5Fsqg3XfbYxCuD9ri4fmF
         UTv+rXp6Pfk2A4XfTAT0qR5T4MKNC41IYjJ07VoVPV5EJAO9DDe+6SLBkLwgYi45j5AO
         nyoSzKu7h/xTCI+NyxaUsMjbP6dZ+iyNLaE+nLy5zbklUSQjfgT8tTkmoU/VfXJ3dQf+
         8+ONcCI0OH55Lw6thQIpxtUQvBtO2r9aQUYNrL+fBc/ed++alD2QyLYFLVqzz3geBsjC
         /RUxNA8Y+jFJWPOCjUxbujoOD5if7WWEwxE/1O33mh5NPOv38oIx5xnDJ3jhSZi8wy5n
         QVNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796507062; x=1797111862;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4I39g3xeqZeajRIn0tYZDGMUnEX+he0tULtWI7bFRaM=;
        b=dqUb9khIpPcQMo87K0lPbuTP1/j63TfpjGIQifSyDaqN05LkOZ4XcR7gebkRvlMhyI
         tOyN3Rnfuim4lGDQCLd27SPXi9ynde/KyYq6zgvMBy/XOcdVr8Rv0KQVCLZXfLc+6W8b
         bZqpOjFWYbZaJxIwBB53u37rT68C+ojuyOPQGM9aQu79J66PgIjGPMa1sYSQpDIcTMPu
         ndmlyNdRb9TfsSDQXXVsqLyTckr4q3+GGF1DDCsCq3Wjt3hXKOk2jDe8ydjK2v5HVnGz
         rK5Y3Pob57eVQNCMup0720edFqRPo3paqWaY+2AN970hfdW32xTNgVpbx48bE7dp8pte
         U8aA==
X-Forwarded-Encrypted: i=1; AL+hErGucMjlpF2yVueAtcx+54YsBUh6ouCt5QUt1DNX5XHnqDKa4vf4XCu8H/2PS7Jta4pfze65CkkcXI4e8mLKdU3j@lists.infradead.org
X-Gm-Message-State: AB4q+uE5AMLKVy8l2mtjZzWB7eN+wv7UoVTqxZqOwEh9/Arl8dBxYq5U
	yPg1m4QuhSjdW36N23wtP8SG7sapc/ukIBShH7b8DKnQj3Q2VCz+rKy/lUbox5H02xAP5SmqPw5
	lq1DDwfVNXMX+UTUy8VAO6WkpnVAJ5Rtx6Xc6j7y2LQDaEChJXAj4t5092mP0HEP8XGMCGWfjqp
	DhDg==
X-Gm-Gg: AZFdTZf38hmg3qfJJCHFdr6THL6s9mNqyElNDDQSqYroEeKkEMvk9AhWmSH1yBjEbGl
	S9D8Ukc8DYlkoggz2iuf5wwzLwYg8u6XW5Osvvj1FDuLvhc3BtWphLjHyjZjWBFtt1QWovGTfVU
	eKK+kRDDRokyfaSdCZoqhJ2CVnFSOjIVHpKN7daxdc4RcdtANe/9UrctWIQZHKoc0vDsvNMo9LW
	VLSEjOweyRZmUo8UE/bcvdUwVUC4R7Je5gH+h/BGI7/PmwuxnCV/FbQ2dT2HAyf295y02DQCQBa
	y2k1sNdmvtpr4Tfct5O3RZOpEdjxbMbZsCs8SvUISCoVQk+0nGfbjNnAHa0xfFjjJ0z9P4LfUhO
	K1NlPVeDwVpIyQNwtTgGo/0BSfAZxLtkhVxGm8rCf28pRfvQV5ODIkJ8qWbe+
X-Received: by 2002:a05:6102:3f0c:b0:7be:37d8:1567 with SMTP id ada2fe7eead31-7daec718daamr5374942137.10.1796507062365;
        Sat, 05 Dec 2026 13:44:22 -0800 (PST)
X-Received: by 2002:a05:6102:3f0c:b0:7be:37d8:1567 with SMTP id ada2fe7eead31-7daec718daamr5374919137.10.1796507061689;
        Sat, 05 Dec 2026 13:44:21 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm13469506f8f.52.2026.12.05.13.44.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:44:21 -0800 (PST)
Date: Sat, 5 Dec 2026 23:44:19 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>, linux-clk@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 07/10] clk: imx: scu: Allow untainted use of
 driver_override
Message-ID: <egthmfk33qbnlxf64dp2fr32er5jrefkuocqmadhpfpsokzxe2@yklsitjlnuyj>
References: <cover.1795171088.git.u.kleine-koenig@baylibre.com>
 <ddc76beb6482214e115d8ab205056456924c5db3.1795171088.git.u.kleine-koenig@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ddc76beb6482214e115d8ab205056456924c5db3.1795171088.git.u.kleine-koenig@baylibre.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4NiBTYWx0ZWRfX8enXdz2Bup61
 JRd0HZfkp7YF/Hty2uIdSalY3+q8EVih9jVwEmI9FhAjeR6JS1JaVO82DegS8pVG569S21lHqap
 uFyTM6nhaW14QuWGPV0Ct32J3YAmUmw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4NiBTYWx0ZWRfX2138+o7AooHF
 MuFSeQ1EEk0W6w4Ab3ccfsCP4NXOSxRMZjSFQJdEpgpL38M+lh7UrzKzVoHnC9udpIggJC5/7wz
 pox/13QO+7A+TPC3gkldDiJ/sGjPJRwFiDXCG9re1wvbUa6RmPM+u1BcvygiYd7QcoRY22i6LZD
 cRV9btdMbLwx0WMfqZum0GJCwH/x6ZAVFza66nVGfjgz0iCyBkCXE6lJihaF2xrfni80eOALt3o
 vjutv+Kj/trwY9DI7Lb12zzNUa26rTeTq6OlMxGzleYRybNA/6XR1ku2kCmtm3zA5c7XdIVMVDu
 FClaXMr5oypAdhzoCG39pHWKKCYzLez/jhY4MBYwMuwvwZw/RekiUpkgYZMERqcz/dUYxFWx/lx
 vHBKaI2pAMcTPch7/JuncyC/Ynfqle+91g/OQ0EY8GJuoy5pERYD8IZQMJvmY+39nPmJlK/EO8x
 8Twfn35xnrvwMknhaBw==
X-Proofpoint-GUID: _pIwFIX43EAsM_pyN-jlBAhhGASfa5wy
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b1485b7 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8 a=4BIntoXic0PzNE1Kr_UA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=TD8TdBvy0hsOASGTdmB-:22 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-ORIG-GUID: _pIwFIX43EAsM_pyN-jlBAhhGASfa5wy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050086
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_134425_342040_1FB30E73 
X-CRM114-Status: GOOD (  14.30  )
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-11-20 12:11:08, Uwe Kleine-König wrote:
> The driver makes use of device_set_driver_override and so should be
> allowed to match via that driver_override. Note that the .probe()
> function assumes that platform_data is set for the device to bind, so it
> can very likely allow root to oops the kernel. This is not a regression
> however.
> 
> Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

