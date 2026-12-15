Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B97606A337
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 15:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w/mHjW5I;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D0P/1E5g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EJ29G7n+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=; b=w/mHjW5IKRSthl
	QO0YVxgIGlusglxuS1qrksRuIrvZ94PydB0jpdGBOUh5KDu3EiIeEa3hehCuvLX10JQ8J13fficom
	0FGWneAsb8XYCJYf0IfYjXPtICcMvQumm42uRVzWqWNXY71JaQ5kBLF97F8o43CrjybWdOEQZUGRt
	2GEMBnpHlFmPwAAIfRUQXw5U+6f9jK8r3qQUhTUDpFgWa8LBxy/hIYNfczM4V2BCZ9Wm3RDf3XAQI
	ZxIpCluYzorzrR1GhNK30Orzo4702BS9zUXA0Yc4qIN1bDKMJuPXQunaz8CTUZum9CvFBYTT9gydp
	/IeMZSqOYPbNiCQ1zCZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUHM-0000000AzYG-0Bfg;
	Tue, 15 Dec 2026 15:17:24 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUH8-0000000AzSC-2lxW
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 15:17:16 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Fjp2602930
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 15:17:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=; b=D0P/1E5gj3dR2lMd
	HwkRN///MMDohGKV/gMCJBUQ8artPU1/oWmfpVWmwAtDgu2NAsMH6MrOoSjVFUNo
	No5ljeaZ0wATJWzYQfK89KmBSUZ6IU0JYuQvJI1HjmSzfaEa2RtBNuAHt0dOW83K
	rY49cEQfDv94rtXlQ/25cUEAATAXck+Ghghv7AxQjfCrE6iXgJK2nybYjemXs453
	8fmYzj/Ip7ki1JboQUbRvNuEK5oenLtxd7957aUyF5L5Ho1qE+TUB/Sul81QR5qo
	znWfTpawmSg9f0Qjp5GYOJ1DdAs8NkwwFBcr/nVosUJB9L7+u+7Rz/skIyjtanxt
	ITx1Sg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma281w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 15:17:09 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f17334f36fso8898685ad.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 07:17:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347829; cv=none;
        d=google.com; s=arc-20260327;
        b=D80R+cuuSCa8F3GmXrA0YT/UvrLfjzMQ4lyCYSdOAe8Pe3XwBY0oSUPuyocWY65hu7
         mTxzmx50qaDOobw33rZDwj7dKA31MhuMUmyI8qGJodu7vwQ2Ysw/SRutJb8rq4x3CF6r
         3ni/r3X8eW1HXYZB4mgOkVJvgKLy+uYOyqnV5UBPiQQ2Q8cX93vcaWi3Sos6nlJBZ0oZ
         HlgHZZfZp9F3aPA1ejv5pOTDHTSv/MwHXWmkMQxNRmG4C4Tk52Iz25lwRZ0oFj2N+Yq2
         +HsmP+/jVP34P4SyXDicOsu+xWQgvFbSd/ezIxFTi/uKv0gJ4hl297/lHfH4CSy3Y8AE
         r7gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=;
        fh=3eO4YjdgC+B3FUlpceaEycGTBVfk79viitA3n2RUwmc=;
        b=K6YEt2is8PEeC3WKoTQkvSz+Wrja1/FuAs35n0QlXymbzqhj9wAhjg33zCUSvbgKAp
         w/jP2kI+/Hi4XfjsqoXaKZ35QYON8W+pF4Qz8bnOzjywsMNZGYbXygPmYEWV0yZU0qlt
         l9fJ/rABhBl+0Fi9JQR0BbWM/SZ8aRTRdFXLFOcUE+641zV1VwCsSL3xwRC6Td+Y1Mst
         n0Q5/Pky/L4GaCyf+QERnp7Wgs6A7n4DcIMLD/USROxJ0rUfHi3avyv/0eST8IT3Vdu6
         RPSPMW4rdSFodUt6c0dpbksjshYBpT3VzjpYQLOXs6Pc90cJ3ipmj55PhBpG8iZ72GXG
         XL8Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347829; x=1797952629; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=;
        b=EJ29G7n+LfAhXBGN3vmY0ioxyVL7ZWfWO7d3UL1ATHdF8OcJsvh1K6oL86L0dLOA5y
         zM8IR3WW68KNPe+lnSG1D9gkPihDjbM5mNSs5myY0u8/rzBA0sfAWhV/CNhr67KTJ1n6
         q1D1s7imhRdaafKdv0zshODfksGInOwHsiyv+7u/3QbakZMeXFJ1EAFzk2aycOPSp1dP
         BY53i5pPYEM8erRluq3kLd0f/MM1oHumqvik8A5EDBfnkS3BzUk6+gx9wLn3T5DjgKlE
         74ofChWkduv9fyajsrOhYB6JM9U6x7Kg/S1J1SZky/ccwWE6OCvmFbF1J5UlxNP0moqD
         0LHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347829; x=1797952629;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=;
        b=1FW0/sgAZy/r8LHJFml8v3AD9Nwnpfjiw/wRfpDWXK1ohW7MJ8zBBSioJMjgahvpsP
         yvVmTGgKPXPlagUQ+Nc63rJQjBNKI102I0YVzswlhwYgeNom9MpCc42pC6XT6ziJqFSa
         BxF7VhEuJoAbeWObXIo5JxyU6zPLU8B2bY9C4UvxCEyXg/qr+FhpNNiHeVE07y6WliD1
         1ieZUOSG0+/pFXbH2RFcbNDDg4yNhqBs1KNhb6yaIbjazqZ82t97d2Zid9Ls7BD6gAu3
         6FeRaeiCHhLXGPGBZpWV/frhDlkI278k8hvyYUi4sKiIhd+Coydiw+rb7LLNaM69Xwk2
         czXA==
X-Forwarded-Encrypted: i=1; AL+hErGfWMJacS56cCjNhsEyoljPfJfUHUMl9HpZj5s0UL4ATACTMav7R9mNeuwP5oD98hTnOfM8qoRp2Fw5p5OpRfv4@lists.infradead.org
X-Gm-Message-State: AB4q+uHYd/bn4r4Fmcbyul9Vb8U+feP3FuqxSwUVoU3k1TNjOqbg2Iiw
	5LXLqcF7I+7bdL/hsk9HQcLhsb5LbpwGo+qH7PSvK8zktuoBBaQc0ZVAqgu804LSJkGBygK+EoS
	YZN/aQf18oiIV7EVGyJ016xFM+ZriuTFQOpFEFskEQR1gY+IuiCWUXhhLD+XkDXyIgAs+0KJymb
	IRPbgrhqi9d/s8yFig+M3jo4/gBxbjVRqBH9PXFhsHcSu/2trx+mFg
X-Gm-Gg: AZFdTZdkV9XCPPXspNNh241jqymuLlz2Epf1qPQnpzC2X3Usy6jmX3TSnLv6l2KChoE
	VK6iQn1WdQOBlBjEZ0C+fMjCWMrnvP/DH1iOSFWCz/voMP632erU7AZNKuxD4mk7h8MOiztosm4
	V2zEiOJdPyvetDqj9j8TEks7Od9kQDclBQddjDiEeDNOcDbz3OdmVAAPPzuShbmuumW9Jb
X-Received: by 2002:a17:902:ef10:b0:2f4:9845:e46c with SMTP id d9443c01a7336-2f5047be3c2mr22752005ad.65.1797347828652;
        Tue, 15 Dec 2026 07:17:08 -0800 (PST)
X-Received: by 2002:a17:902:ef10:b0:2f4:9845:e46c with SMTP id
 d9443c01a7336-2f5047be3c2mr22751445ad.65.1797347828097; Tue, 15 Dec 2026
 07:17:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-mt6797-msdc-support-v1-0-1e78263a95c2@protonmail.ch>
In-Reply-To: <20261202-mt6797-msdc-support-v1-0-1e78263a95c2@protonmail.ch>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:16:56 +0100
X-Gm-Features: Aa3M54qJQY4-V-9ogbUj8gtvjdWeFY_KmeJHhV9XD77HtWen5QJwAG8ug0A7Ujs
Message-ID: <CAPx+jO9nLgKLHgE63-XZS6xCT5iBCGnC7v2Zw-6km2NY-s__ow@mail.gmail.com>
Subject: Re: [PATCH 0/2] mmc: mtk-sd: Add support for MSDC on MT6797 SoC
To: bengris32@protonmail.ch
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, Ulf Hansson <ulfh@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Wenbin Mei <wenbin.mei@mediatek.com>, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX3CL0DwTC6vBG
 TL7RuKNKVqlyn9j07oHtnk9BT82gg/07LKPQXCpFZIcIKYTMmqf2Po+nGBM9Db59j3nuGodocsC
 676h7naHtGuS9rQVGUoX1Xwt1iTgeoI=
X-Proofpoint-GUID: wccnWaXYsOkx8Oe5oWCerLpfxW6G4OEV
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2159f5 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=zrwDylcZ_elSdy0zgZcA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXyGULEjJaBgt6
 hQeFi2MSlJ8K0XnWtVhrCNqVuFUdLbORvs7TBSb2YFV7ajeHTtNigw0hCPNNUpOeWuBWHV2mYdn
 ViWFidK232i9leLu1k/KpZu9btuwLu8MspRwR6QW/sZqy3KL1xESS31BCLPP4NqIuiwC2vHgUSa
 /6TcOc8XznujfJxS2DMpqZRBZKsHOspiuxaZ28IoFaDw6/UWND12QUbVS+a35kJvmsZTVHD4Dcc
 spC5+H1EHI57yvAHqbpsHgFzaHIDh5kmC2nCd9vrfxUNqsau/pXF7ge74lB0OANg4P8zNNb1RGp
 3DnKsCctOHcvu3c8/UGahv8aDlPUNu4pLMT+XMsr7tctPFQmjAUCS/eiGHE27zGPaWXmjsCxyVv
 pKFKgN1nfRs021gNfrqhW84k2WfqO8MyRi0rFHkXUI2L/gnGX9PWqUNYULPKpOAJsJ3ObPkzEIx
 J05S8Ot/nSj/4pUKTPg==
X-Proofpoint-ORIG-GUID: wccnWaXYsOkx8Oe5oWCerLpfxW6G4OEV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_071714_267942_E96FE48C 
X-CRM114-Status: GOOD (  19.52  )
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 8:13=E2=80=AFPM Ben Grisdale via B4 Relay
<devnull+bengris32.protonmail.ch@kernel.org> wrote:
>
> This patch series introduces required device tree compatible string
> and platform data to support MSDC on the MT6797 SoC.
>
> The associated device tree updates (adding MSDC nodes) will be submitted
> in a later series that includes many fixups for the existing MT6797 devic=
e
> tree.
>
> This series has been tested on a 96boards Helio X20 development board.
>
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---
> Ben Grisdale (2):
>       dt-bindings: mmc: mtk-sd: Add MT6797 compatible
>       mmc: mtk-sd: Add support for MT6797
>
>  Documentation/devicetree/bindings/mmc/mtk-sd.yaml |  2 ++
>  drivers/mmc/host/mtk-sd.c                         | 14 ++++++++++++++
>  2 files changed, 16 insertions(+)
> ---
> base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
> change-id: 20261202-mt6797-msdc-support-088b9b4c18d2
>
> Best regards,
> --
> Ben Grisdale <bengris32@protonmail.ch>
>
>

Applied for next, thanks!

Kind regards
Uffe

