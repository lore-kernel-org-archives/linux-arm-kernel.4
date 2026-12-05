Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3DE606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 22:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZJpwZ4oz;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E1qIYyV8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gXuykdMB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VC6yDV+evKcn3rA1priGDEuZbaqZOsKrtXD3/IPiQHA=; b=ZJpwZ4oz17DVBx
	vuGSxKTdZuKhrIPT6Wdy1eyr+W8LwQFs5ZIQeaCvzyOeoJyH4UhzdbsuqUc2QjidYeRv0X/9ubIwU
	OlOXe5ruZ9S9qbufE0H5lni9eMOADCzJVoroFGRBqJhz6Pu5cBGq5Pv08dtxTc0eLKRYDcfW4zkUm
	6oOCqt1rTJsflx/1K2L2wCMVlJR7JxKpEZAbfq01dYMcmPCxmg1R/0zaih8vZClOpoyc5NWP9E56v
	jWEwHpWWbtb5sbMBVerKDkmJ+5sUiiExJ+/TiUkDAKfR+eAkrSdTY4wxrZDkIBUXiNHr2y0UFTHMo
	L87ueXLfX+9rOTtRa3kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxsm-00000002vee-0iB8;
	Sat, 05 Dec 2026 22:05:28 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxsk-00000002vdy-0KNC
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 22:05:27 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K5wq42162644
	for <linux-arm-kernel@lists.infradead.org>; Sat, 5 Dec 2026 22:05:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VC6yDV+evKcn3rA1priGDEuZbaqZOsKrtXD3/IPiQHA=; b=E1qIYyV8cztPLJ8E
	Q2NEUAu7F2UosiZo4ngNaho2z5HqbKpFi8dW73GnpR960XNTD9wZTkVvQnr4kJsk
	pUQMN6O4GFks3VUYDq4WYZ0enGph1q3LGIqx6Ol5TEhZ0vw440LYwSgFBtWiK+fv
	5yxHxkm+gifLoAFh++8yc1ziN/BFU0OHHelYrvNXrTPyhjgVlSqMRv0Cys25qm4A
	15lZ+ncXQfE48BrB/3lQOhcsTnNkefM7cUJW5P6UzMNGMUWhR9hJ7GADQxFpOxx3
	RemCaTptcvoQpoufmtLV6iYfYCPY+KzWyw1jBeLHJXIk6gfj4B/FmqNHxoGj8j+s
	xfe85Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs283n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 22:05:25 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495af07676so313120485a.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 14:05:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796508323; x=1797113123; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VC6yDV+evKcn3rA1priGDEuZbaqZOsKrtXD3/IPiQHA=;
        b=gXuykdMBqqwQ0UtHBtZYxDHGZRAqj1Z+w4R1I74Oc/l20UywGM/4I+1mUeajRbiXxk
         5dTEFLQXIkp/Q9PVF4blZzQdorW4unWlGlaDMm4n6GYaOzTYadkFl9Ir3rzOouK9ZgBt
         39KemVKE5KdKHWTVfciHXbFhdlb6cWqeS71nYd9qvD/h3oNwvliyJIPL91C3NBFUCM9e
         gPJsdKfoMBWuvaO5cEBX4DL+ylT5AkR61HiBs+aSvAC751n6Z3zizWqNvZZYDKNUcNzK
         6ZCv4GNZ7edCY/rR/gU/RldhdEJx6KzdYbWGxzAbLvrD2RrSJbiTmbDbp74pFWeS99XJ
         QJQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508323; x=1797113123;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VC6yDV+evKcn3rA1priGDEuZbaqZOsKrtXD3/IPiQHA=;
        b=wKANmdUO68IBkuREV4WSGbqoGTs2zsmXV68bFkgxzqUInlsouudua976KKDHxW5L6z
         oVAofWcgGPhrm/NW2lzrJQw2+AaPiWp0GTRSwo8BfW9fET/Tek2JjtpkNMYpL/429qiI
         2PbJp5RHbD1eY5uGkJ95xn/gvQ/i3+R1icebJtFMzOUA0sNAa6+DEMRFwLBhQEKins6K
         vMkZqag7wbUjpDh9wU+/0qeztmjdDBlzc5O4Ab1Go4ZzTUDIIZ97PgbAaqKxNN1Qx677
         XbXt7jyxdUc8+atlI86wdSk78kySwR3txNVKCCooXXiBN0KUbmW8VwheQzrmgwCnndBs
         xtcw==
X-Forwarded-Encrypted: i=1; AL+hErFSKbRnDbYjoGCTZf6mQVvWUxkGAbiImSdIxna6ssu6fR7EBHuks2q+f52DezjDr8oMR/Uhu5UDUjGWGLG+rOoR@lists.infradead.org
X-Gm-Message-State: APuU4Z9JKBV88+gM5GN1H4LXCgiXzzXhsrlptBOE8qP7zG0YPf5Xxw7y
	aKwnixWyvin2CveHenLkgoUV/SRnogOeFxkV2e3rew0pUCY5FTTtZNGg9i50eoIEtFeOG6Fcr4d
	wTvxw2sNAcT85gdaNa0iZhGyelyPPX5rm4ngpkzvklWeL9+DqbkopARFJntPubDVHNu5UxRug0X
	y/NA==
X-Gm-Gg: AZFdTZciaaPbdL/G7MXYKtd4voMfs7xv/pe9qwLrV5RyIaBylquPaXM8JZGR07IVxCx
	vStdCGWRqCTRJsfhwnnuVH5Ya8eMuwRAFvbi2RinvN+8UUL7Mbj5Yv0swNs1X2hTpbDvOK7OBp8
	2y67TebIDdK5uSfVi2jjMqKycdIHSsZvhB8ox8AkwU1WKrHT5qbWepJedtMR/6yVpCcueX8bHsV
	Ecw0BHyUznBYDfECEJ3vy5Fv/qKNfpBivpbGAs0T38166gXnObrenzEL/lBpqVHoRK6oFebs0l2
	crxzLowI/oQP/p5eZU4qEE+jvSoQxQZh8lU2dE8vKFSTJWigAJqZuVQY9kgd69rGJreHgdZWECG
	JMNO7QZLneu1LOt4RchUoAZtqh0ha8TCcNBXZ1yCFfMFFRGyI0cPEN4tS8zptPX0y52zr2OB7QQ
	==
X-Received: by 2002:a05:620a:4444:b0:939:6de9:4cff with SMTP id af79cd13be357-94a827db0damr999178385a.45.1796508323395;
        Sat, 05 Dec 2026 14:05:23 -0800 (PST)
X-Received: by 2002:a05:620a:4444:b0:939:6de9:4cff with SMTP id af79cd13be357-94a827db0damr999175785a.45.1796508322852;
        Sat, 05 Dec 2026 14:05:22 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeeef5176sm132467025e9.0.2026.12.05.14.05.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:05:22 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: abelvesa@kernel.org, Pengpeng Hou <hppiscas@163.com>
Cc: peng.fan@nxp.com, sboyd@kernel.org, bmasney+clk@redhat.com,
        jbrunet+clk@baylibre.com, Frank.Li@nxp.com, s.hauer@pengutronix.de,
        kernel@pengutronix.de, festevam@gmail.com, linux-clk@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: imx8ulp: select REGMAP_MMIO
Date: Sun,  6 Dec 2026 00:05:13 +0200
Message-ID: <179650806958.1763228.16220871399445074441.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130130348.78719-1-hppiscas@163.com>
References: <20261130130348.78719-1-hppiscas@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfX/002c2PDh7dp
 +pgCW5t7VdZL3UqJAhftmhWRbR/3E200fVKGm16Kxvv+44+OK9AO8WmDZWUWfL+CDgGJmviJUi+
 bXFaL691bvUEosX4LN9vOQsYHGraXUJyU9nvcv+TiMYGFY0thKEFYKdXfhZlp0QIh3D9paXbcOB
 ziBbeYjxxIwQXo+5gODdK8PS68bo2fJRoC8i34KhukswGesv611Qq9kBN5d6q1vYdry9wCITrvl
 hUIV0kBL+2W7If06i+cVDVUuosQJ//aE7JO0jHIOY5E4WalBGe9vikepjjr1wHYXbwBDoL/87Ep
 6C/e4lbaNFl6A8bYoaRjaEa9WyyrzkxmUyAwCawTzJg0toJS4wFlr6MqFlk9gbdMzfrl45FPmVd
 qZmxjwHI4FphviBsqf5PmiFbjfZSGbeiaf04tCi6xirrHY21lEqUTtJpo6Oiqk44knj9tVVUmIz
 K+Biz6iJabAtw5zw6mQ==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b148aa5 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=Yhi1oHZ5zbdxLsb3pL0A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfX67eThxxLGuxQ
 VhI1dGZj529uhD1c4/hWk26Alu5cPfMiB0iQZyvBZWkNpCVuY53fNuWN6j7onLBjLJ2lex51xvf
 Rc2AbgEk0GjpKohgN6Vtdj1IjRp2PvM=
X-Proofpoint-ORIG-GUID: 2fxILHTlemWGDuK5-zBUZt-uCvfgJuu4
X-Proofpoint-GUID: 2fxILHTlemWGDuK5-zBUZt-uCvfgJuu4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050087
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_140526_154212_A3BF6765 
X-CRM114-Status: GOOD (  12.26  )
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 30 Nov 2026 21:03:48 +0800, Pengpeng Hou wrote:
> clk-imx8ulp-sim-lpav.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but CLK_IMX8ULP does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> [...]

Applied, thanks!

[1/1] clk: imx: imx8ulp: select REGMAP_MMIO
      commit: ef22a96a4d7de7d67e91a766f1b47b40f25b1f57

Best regards,
-- 

Abel


