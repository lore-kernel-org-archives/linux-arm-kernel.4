Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A776606A69E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nDINMF9g;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gaE2xaB4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J60e4uyi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YAlyIf4JAn0lLv6p3oNyIg+EWzP0aqlqFC6OXaIecrk=; b=nDINMF9ghILNAh
	/hKGR5I58z1Aes04F1/gBF5xdAyzs5lhFvXlA7+EETELxmknwNKJXxeXPGAXm3cymSgI7okuRbdko
	Vsy70NewJ0ffdmJUk/9VbCRqZZpdcmHulKC85RdMr/mtbpNDPV2QHfCBVuMvieiFuZY9ms6f6icaG
	ufAZUeeoPd8ve65yunrKBO1pLaJa4kopwqxUxA3VhrIoKCaZLvRDMMBlB2zbaSR/jZcgba0V5o3Ir
	7wUydo8BfIXTZ2xwXiTNL59Vx1LYkH9CDQ/OqnWzd79B2zzNKRNJ+631sIlkOUosmm3vSphmW4ZV3
	/lUu3C3F49dScsYj/cGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd456-00000007Joq-49lD;
	Mon, 14 Dec 2026 11:19:01 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd44l-00000007JZh-2xnv
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:18:41 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKmR1079082
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 11:18:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YAlyIf4JAn0lLv6p3oNyIg+EWzP0aqlqFC6OXaIecrk=; b=gaE2xaB4XLg9hay0
	TDO/F06HRj5C9dJDjiTSovvPfyVNA4s+CU6RK46/AtZNYznM069HGHtgAM9Z1BCM
	TqrZx43ABvX5zn+11NvNW6AINN0OZxgCHjSMjaZWJXjc0YAgVzIaSxyjPaNBk2q7
	AytX3Lg914UZURCQqTiQuyh8lXyRRuaOA4m/1Y51XhKXZjlbpiR/QUOD1i4sjaz1
	hWnZhvdAXGfmrbGR9Wkbn6FzPpQffTtPE3/FkcQTG5eg7qH5rik5Hct9q294/5RN
	r+h/zDws7RWMI+lOFf5RUeSFCB0TBIYZwgAy5zaa//eLCTQqp7CLX2ouBwfff2H+
	qhFeDQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gr216-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 11:18:39 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a12a786133so2436654241.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 03:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247118; x=1797851918; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YAlyIf4JAn0lLv6p3oNyIg+EWzP0aqlqFC6OXaIecrk=;
        b=J60e4uyiezKgDw8aSUidPbhvw1CLQullc4UBOvKXtPLNTKRxnXfXNrjHxwKQVhyOLA
         j4vSHiWLP2UUpYYWyICsrYfwrjJi++Dk/iGXdgAhImq0B4x5/cHOWF31Xqf4D6dWkWes
         HQCpi+OF8BU20bdgQbR21TPtB4avGq7Bt2wyihOLUTeMnL2luqBnfZEPWgPY8Tqe864J
         y08kpKMiQhb/Vm/GRm9dVp6xVpPc+jNBNMz6eUTg9HEjDEwo2zXY3W1+6K3HMc1KHcll
         T6LJ8Sr0MkRuzs5xWyZfOCnviALyspu7NJUW8hWHPLiUTfYmND4anmisdnmXfbeMs94d
         NX6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247118; x=1797851918;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YAlyIf4JAn0lLv6p3oNyIg+EWzP0aqlqFC6OXaIecrk=;
        b=SCSmx3gDkurIrUxIHnuLGPw9u+wz4gJQ8VPq/ZJQL3E4t+t61FwD1UrHnNO6Eq2YP4
         Pe3raJVbNCrs97XYKAYqzG1V1TfYV4srheZjQfE6zwXiKykNNInaXnfKxsIH37lH+Mgj
         dK74ro9dQLdmZP+hcLlQ5v4wgoK5hwuUgFzWbThGfWk9X1aXJuPhUK22ipzFh+l89Iu2
         3qwF3J2NOp85D22BfeauBmAQaysYk0H+pgGWVYrYCFzgzK1bpC+D1pDFu/wR8gWD3/su
         X7DEiQqYpYrLpxKz9EaAhwf9Tj6TFEOwfOjFIgOIR62DD2X8hViJMJb3rKMdr/5kam0z
         FR0A==
X-Forwarded-Encrypted: i=1; AL+hErHbflgmlvCC60sewJbUek/Zej7siGF1F7UvAy1xCMNygey6AtXKMvgylnm6V7GrZMUtgIzB7YziHJVu9mBGtu6p@lists.infradead.org
X-Gm-Message-State: AB4q+uEft5sumAymn30FOoC93p45d/MQ6hC49b7vp3YXxP/iY1KICuJB
	dk6nR7lQGersUJ9ewmuGhd+aC1gpeeC0c+6xKhvNplcQyHvc4HNYElPtObsz79WoP/ak413MEjr
	zF+YSJQBj7c9FG2xYr8Y664YrPh96Nvra8C+8dHYkzbx9iLdO1yUUseFpfr9hodVmXr9AA+Gphz
	ru7w==
X-Gm-Gg: AZFdTZcsyPW8Y6vha9vIV1Q082YagDfrFPmibevQhfisYlVkx+1xhI4Fqei6yTRAOtg
	aBt7jCxb/wh4OVroSvNqT7ZwBOouuBRnkXu3KbkA6cUJjjNU8XmmcfZmtJnN4lLBy9oRlcx2Wgz
	ZuKWQVKGer+2Q9JyL+pLsslIqx5vJUj2hqguY7rQEfgl/3S/m4c0y43DoUukCN86jmxzOWRBgKD
	piO1XWnOU20ChwcZLXHxovxLB8BFqgUzy7jgBcWD61qz8I0YA/z3fnM4XYsKdkVFe7G9D2nNWbp
	nZBraPWQeFrKOBRMrvxDlhqrk9/wJ/OImgwg8krSMeyAhZrf07SVI0Rgx6Iv5zStV5gZrcHFawN
	P6948lbkaNBgoYWMahHEcKUn623qxypMvsGXqyTU1PagbAvMkvbKzI7Q3I+ytyzVPAbV+XQ4s+6
	uPg3udfqOS
X-Received: by 2002:a05:6102:5489:b0:7db:19e5:ca0c with SMTP id ada2fe7eead31-7db8e196b64mr3092555137.28.1797247118038;
        Mon, 14 Dec 2026 03:18:38 -0800 (PST)
X-Received: by 2002:a05:6102:5489:b0:7db:19e5:ca0c with SMTP id ada2fe7eead31-7db8e196b64mr3092537137.28.1797247117427;
        Mon, 14 Dec 2026 03:18:37 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm9895417f8f.2.2026.12.14.03.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:18:36 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        =?UTF-8?q?N=C3=ADcolas=20F=2E=20R=2E=20A=2E=20Prado?= <nfraprado@collabora.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Haipeng Lin <jimmie.lin@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] spmi: mtk-pmif: Fix SID bank calculation in RCS interrupt handler
Date: Mon, 14 Dec 2026 13:18:20 +0200
Message-ID: <179724681408.601956.8034846678791344366.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208-up-spmi-mtk-pmif-rcs-bank-v1-1-0ff46b780a18@gmail.com>
References: <20261208-up-spmi-mtk-pmif-rcs-bank-v1-1-0ff46b780a18@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfXx9ss2xHnFGjV
 VV+IlDlC6Y4RyADxzN1iLI9hBuWjVXF/i0uMa0G5vhIuK2re46vZZgJCmryM0uZ+AWiAzjjwz7P
 wkvUbv2muVT68B4ant2wsfOFGTdn1ugMtTn9IsqpA/vzhskfRZwXOyh6Zj0hSckn/r5wYhh2s2a
 rYKdLIJZgKKliTIJhvCK3wFapDbAVTlr6u9bGmeAXmQlo0OCtdd3/IEF80wYCkC6ui7F6pEggd1
 xUlzDBgy6t6eaX9XGVitZVRww78FcvaglNEazWfxz4fBnzyQAgR96nZvZVKtp1sbIEu2LBATUe3
 kie/bFFZXfAvWAOZLqCDL2tG9APei5cRxQuppeaoDdUh0xfWQHjzSeP6LRpz5lgUcSH5S7m0Usu
 BCxSh64w1sRmvkEp01HLvSxhYnGsTr6eirM46zsz/hEzFAUQGicdthCyuWGcgSw7qoBL6IcqD72
 8wdFeGm0lHH85/BQ8XA==
X-Proofpoint-GUID: mBh6LeLSW_y1dOp7RRtSoAnPulkMuHHE
X-Proofpoint-ORIG-GUID: mBh6LeLSW_y1dOp7RRtSoAnPulkMuHHE
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fd08f cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=N0kxO0_B7cy9Ro93dEsA:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfXzedul7QxZRX3
 Ns+l+rSmIU4pEoYXQQLqwMhYmne/ikVC46o10+MOCZa47KZnl8K8f8lt74GqCk6Fe5qltx9we3D
 sAVgva7L6MQEBO1iYrdAVqojg6Ghzkc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_031839_748188_DD8E4A30 
X-CRM114-Status: GOOD (  12.85  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 08 Dec 2026 01:16:18 -0500, Haipeng Lin wrote:
> Each SPMI_SLV_x_y_EINT register holds four 8-bit slave status fields.
> The clearing mask and mtk_spmi_rcs_irq_eoi() use an 8-bit stride but
> mtk_spmi_handle_chained_irq() divides the first set bit's position by 7
> instead of 8.
> 
> Divide by 8 so the calculated SID matches the status field and each
> iteration clears the selected bit.
> 
> [...]

Applied, thanks!

[1/1] spmi: mtk-pmif: Fix SID bank calculation in RCS interrupt handler
      commit: db09bf5cd728ca1843dff5b9f336c8a4bc1225d5

Best regards,
-- 

Abel


