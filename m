Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F043606A331
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jgOMZ0hK;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B09aaE//;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bRrMeG51
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hA5rpw6BlNw7gLU5EL8Sc3WaJ1g93FPENPup385ePdw=; b=jgOMZ0hKUCKfFQnEdYeiWq2IOE
	7HPruCNQ3BYx+K5zdQjhDeY2tIqbui8BZ2MB0gi0V5//YFIW7X47O3LmcqiwGSxiryopT+X9hUvYS
	rgJX8yqISyOGVcGuo6Cg19aen/kXU9s0ddfqZUfXYxm07WMnOTFr1O1R2HK4iCJ4LRQixH7wdFxYD
	StZHJCeyJ3gLq9YniOzGLtGLf3X738yeMmVEdXY43pUK5gq8xOLjJAmbg81NotjlFIHWiqd0bAaFU
	l13rD7E7UnIp1sCCO01Hn2UA8eBx8kLTTdXR55JF50SXYnZaQAw4b53mUoDtbLFgVZvOz3+VEBSHi
	5L6OxS0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Ub-00000007w7C-37pM;
	Mon, 14 Dec 2026 14:57:33 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7UY-00000007w64-32Lq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:57:32 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjs2Y2324255
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:57:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=hA5rpw6BlNw7gLU5EL8Sc3
	WaJ1g93FPENPup385ePdw=; b=B09aaE//msO244RCZclO/fNA7+t5x2ywn/0rEF
	Ib2G7UYzF5LGuj0henZzr4ZXsyRvGUaEwFtEdvXabb2NGJwrWgKBo6lN6rhBCKem
	rogLhqKD1Y+syGiaIRKKTy8zZ/ovSmmrItXy5bEEm9NiBmEo5ObFrbHPsHIYTwE4
	E0MYdZbahvDOzjWhWepNR85RsH37+kwDSgBveajIpbftHjrEEt4tfnvwoXEwL+vu
	OAoFV0wOmhGdSBzVVTBiyWxG/gDJU9UmiTeC007Ia1/gqRaCdyEbaiIAfh2BL4Zi
	f/k4VCk7iuYvRbkeHf23BmDFo+bh4KZyUPPwbtVL5W68IZ0Q==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw1gb1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:57:30 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so2120126a12.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:57:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260249; x=1797865049; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hA5rpw6BlNw7gLU5EL8Sc3WaJ1g93FPENPup385ePdw=;
        b=bRrMeG511YlW2k5BcaII8fpcpgPEumn2f3Iqw+2eYlwR+UaOYG2enHRxVuvUV1zg5b
         0wxTKVvuGQNGIOWMrxQlsmcveoDyHqCkyoCjP9L0+Ljq2oZ2/0zVhCkqSupdTibzhKZ5
         T5L1WjEEHs+Xb6kSmzyf/Rz7TDhqS4UyNCbhrwlzcfkuWMKlDdbWATQr+Y3vBVDuYLfO
         PRQlMzs1Wzh/EIfKSILvU+Y77K+Xg4/6D+x8hE9ClEkSve3PkCG66+0O0eJiNzJepHqJ
         K1cDG6vFtZ2b12Enrkh5bH7nC9YKXeZy9SKmiBno6BcCL3CyMHlG3NqyXEoGlo0W5nrB
         3u1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260249; x=1797865049;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hA5rpw6BlNw7gLU5EL8Sc3WaJ1g93FPENPup385ePdw=;
        b=SpQE2GwNVNxwPcCbms/EkhJ1Rbw4vDQImZvGlyG2m+H+wnXOyRzNHZtVbdNtFkCGOJ
         1KSbTAFA6vqo0uTBnEmqgg/0TMt3Ds2YqHav5a6+jQfyAOABWhpnb1WFjfVcUrJonxdQ
         ZXNMbKft51/iJSMwjs3SDeMh4JlgNmKbHpuKUjH/wRgXLpqtcs/MApWPwbkUaxEatgSx
         PwQ9Qcb6NIqymiCQUbAtrSev/Nu+lYlAIdZGzF+gkB/SlEjm1f4iFHT1nlLUO7It0Q1B
         9ELtn6ixSw01uOkV3CC10XE7MQ4gZQPYVoxbVIQqogBYhqLMLnF0lbWeFGhSMC5uH8dO
         sibg==
X-Forwarded-Encrypted: i=1; AL+hErGeJQauUKsu5xLuTbDGi9QKU9X5n09bG36nXIWVqH3xlTvA4NQ0Xga9120M9C8sj4pphG3skMqOpmNJ/NCQPBQX@lists.infradead.org
X-Gm-Message-State: AB4q+uEMZ4KG4WmSh15bfepEnfAntKPHxxyv0mG09pNRBHyGtyyCfCHA
	ONKYgPnM8z+8ePLMp2A3PtuLV/Jd/JqNXfJmsL3XBOt15H+IxdShUCzVK/1ALX0EGsFkbyGIqV4
	pSowM5yR/IEFrtBH5xEP6KyYuZPOfuLJUz/p7GBYr9w9hMYEERZem4LtuqbkKLVmb5eEQRJECEP
	VcMw==
X-Gm-Gg: AZFdTZeNuRrPp3AvsQ3RjeWEunKDLUO/Oq438s7LaY+776X94zkFtkhvBLLjVOUnHZe
	K5rdDaGIA6OTl4/l7betUgS7amuJjli5HnDYWJfM8DtTMmf26DPmJuAKLAcUrriwlAg7+lw3w31
	DscOF43xTggPtpkqARfcAHPZ8dkb/yqMhJ8nEzAyL5oP8MN3q0GQhZLrfnbXVZmpMxRu0pbLkrl
	/mxxgkw6BXkG6Qg4NUVXgE22Foar+aN6Zow+Qr3cZ7nvcCV3Blq965wFsqWenJz0N9VZ5rrOOyo
	W5FmXmwIY3ZM/q17bLLz2tk9qog45I0FZS1q0p1i/iBYSxufXSVgo00Sw4iBYKML8W80IriY/1Y
	PaaS61BPKABHwhMxSKpzNRmrBQThfw42Jf+UU9zk0vCNFDszLAGk6vhvN/DFmgeo0DXxFUYw30h
	EpCu/ysBLw/7PlZHaVGhd120U5gldVgC3s
X-Received: by 2002:a17:90b:270e:b0:3b5:728d:2d1b with SMTP id 98e67ed59e1d1-3b8e9fecc5dmr5057473a91.43.1797260249381;
        Mon, 14 Dec 2026 06:57:29 -0800 (PST)
X-Received: by 2002:a17:90b:270e:b0:3b5:728d:2d1b with SMTP id 98e67ed59e1d1-3b8e9fecc5dmr5057417a91.43.1797260248728;
        Mon, 14 Dec 2026 06:57:28 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.57.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:57:28 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Subject: [PATCH v6 0/6] arm-mpam: Add basic device tree support for resctrl
Date: Mon, 14 Dec 2026 22:55:28 +0800
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAGkDIGsC/4XOy07DMBAF0F+pvMaVx6/ErPgPxMKvUEMTGzuJQ
 FX+HaeVKAsSNiNd6ercuaDic/AFPR4uKPs5lBCHGuTDAdmTHl49Dq5mRAmVpGGA+6R7nH2xYz5
 jN+L3IeEypRTziC0IZy3TXKsWVSFl34XPq/78cstlMm/ejiu5Nk6hjDF/XednWHu3pRb2l2bAB
 HstmWqM106op1jK8WPSZxv7/lgPWgdneicV8H2SVtJ0UnJhDO2k2CDZDwmEtPskqyQToKSlhjP
 TbZD8F0n/Ifn6pXMaPOfCGr1BijsJRO2TopIgCGNCN4q18Ae5LMs3NtoyoCsCAAA=
X-Change-ID: 20260731-mpam-resctrl-dt-knp-support-c15dcc3a4a98
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260231; l=8034;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=zCg1MNtIixXfOfiJd9l6P50b6nqc3WYzkrmnqrvFkko=;
 b=6gfXq8Dmx8nHzFum3P9Fy3T5FFNtPq9NSJvi+g+TtQEUHsUQrq48SuN813vWVth/5gKeDbrAH
 Q3k4U6/DPQPBOtCpRw2y6aOX0GKwswJEptD7qr2zk7YjzDL/oeszlaM
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Proofpoint-GUID: 3IzCKjzG2eSPPo88-54NJ7oAgSyfoe9k
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b2003da cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8
 a=Ikd4Dj_1AAAA:8 a=ag1SF4gXAAAA:8 a=QyXUC8HyAAAA:8 a=20KFwNOVAAAA:8
 a=omOdbC7AAAAA:8 a=JfrnYn6hAAAA:8 a=pGLkceISAAAA:8 a=zO7xiSDGFKMmiMMs5ZgA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
 a=FO4_E8m0qiDe52t0p3_H:22 a=a-qgeE7W1pNrGK8U0ZQC:22 a=Yupwre4RP9_Eg_Bd0iYG:22
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-ORIG-GUID: 3IzCKjzG2eSPPo88-54NJ7oAgSyfoe9k
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX+Qh2TKRIV+2j
 bplwTeI4OoygvBE5ArxpTueKtQq1eZJtupvIg28rXdmSxXfzAjG+KeDBZW3XGgAvbC8CZ09j7oz
 bgoPMA08/rWwDRizX0IBZJHNCWwdB0XbNunC8jCtVqhvXJuTucgm70deyfvVcDkS6Y79GZfsGQ0
 JUxNa+/k1cyJMZNkE17OzctYEn9/fi9EUaL39FVr9rvNN0BkXEOIlW5nKHdU/F2p2LBH+RcdY2u
 ASgYZfni2/zTavzB+aq7qfSuMbwdFDAFYyeg2TJ+MJgX79msYUYFopP0TsXg+gm+Fkg2I36G0Ar
 8+lmpwCp73l+RKqREuYH5H3oUs2rFDmFTniOJgvLmkUoW6y4l19d64DEB1Y8VmenCRH+mAo7GaF
 Eh7DjTCNa2Yi2kRdv7d13nbMTP/ifjr4YuSnRbnaCUB0RR9oNBYfgUxAp39R9bo2/uYSHSE639O
 19yRRYQzYYOa3XmVA5A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX3vYGe1mloHj/
 PD/n5sLLrPhDZkeAeHzGCWqDCGl9MGz++jQX6HzHmgbZiEgH7/nZuokr6Dm2/B2PvfWQGFnSS3R
 Fww3ujLnXasJxsp/xiC8oXzahpChTxw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_065730_773236_2743ED50 
X-CRM114-Status: GOOD (  18.52  )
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
X-Spam-Status: No, score=-25.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Arm Memory System Resource Partitioning and Monitoring (MPAM) with
resctrl requires device tree (DT) support before it can be enabled on
DT-based platforms. This series provides the foundational DT binding and
parsing support for MPAM.

Qualcomm Nord is the verification platform for this series. The new
Nord L2 cache binding describes the MMIO window. The DTS moves the L2
cache nodes from the CPU nodes to the root so that ranges can translate
the MSC register addresses, while preserving the CPUs' next-level-cache
references.

The patches are based on earlier work by James Morse, Shanker Donthineni
and Rob Herring, with fixes and additions on top.

Inherited (authorship preserved, with fixes noted in each patch):
- dt-bindings: MPAM MSC binding [1]
- cacheinfo: expose cache-id generation from a device_node [2]
- arm_mpam: device tree support for MSC probing [3]
- arm_mpam: memory controller MSC support on DT platforms [4]

[1] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=b38bed339681
[2] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=2af39084438c
[3] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=a6ab8b6c77cb
[4] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=c1be40782ace

Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
---
Changes in v6:
  - Drop the two standalone fixes from v5 now that both have been picked
    up: the RIS index range check and the MSC MMIO window size fix.
  - Require compatible and reg in the generic MPAM MSC binding. Fix the
    cache example's reg encoding for the example bus, reorder its
    properties and remove unused labels.
  - Clear the output CPU mask before deriving cache affinity from DT.
  - Remove the remaining explicit RIS child parsing and the undocumented
    cache and memory resource phandle paths from the DT probe code.
    Retain memory-controller MSC support via its compatible string.
  - Add the qcom,nord-l2-cache binding before the Nord DTS patch, and
    move reg and ranges immediately after compatible in the L2 nodes.
  - Link to v5: https://patch.msgid.link/20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com

Changes in v5:
  - Restore memory controller MSC support: a concrete platform user
    (DDR egress MSC) has been confirmed and verified on hardware.
  - Update binding: restore 'arm,mpam-memory-controller-msc' compatible
    and add a top-level memory controller MSC example.
  - Switch platform DTS from Kaanapali to Nord.
  - Rebase onto next-20261014.
  - Link to v4: https://patch.msgid.link/20261028-mpam-resctrl-dt-knp-support-v4-0-bdda1e445cba@oss.qualcomm.com

Changes in v4:
  - Reduce binding to minimal set covering only properties in current
    use: remove RIS child node support, memory controller support,
    arm,mpam-device, cpus and interrupt-names.
  - Drop memory controller MSC patch (no concrete platform user).
  - Drop RIS accessibility patch (no concrete platform user).
  - Update DNM Kaanapali DTS: fix node names, compatible, ranges/reg
    format; use 0x2000 register size reflecting platform implementation.
  - Rebase onto next-20261014.
  - Link to v3: https://patch.msgid.link/20261008-mpam-resctrl-dt-knp-support-v3-0-35196c2b43bf@oss.qualcomm.com

Changes since RFC v2:
  - Fold the binding schema/example fixes into the binding patch.
  - Fold the foundling MSC fix into the DT support patch; remove the
    unnecessary parent cache availability check from
    mpam_dt_create_foundling_msc() to keep it consistent with
    mpam_dt_count_msc().
  - Remove the #ifdef CONFIG_OF guard around the cache_of_calculate_id()
    prototype in cacheinfo.h.
  - Remove the [Yin Li:] annotation from the cacheinfo patch.
  - Rebase onto next-20260918.

Changes since RFC v1:
  - Fold fixes to inherited patches into their respective patches with
    [Yin Li: ...] annotations, as requested by Ben and Andre.
  - Move the RIS index range-check and MSC MMIO window size fixes to the
    front as standalone fixes with Fixes: tags.
  - MSC MMIO window size: genuine off-by-one fix; the ">" bounds checks
    include the access width and are kept as-is.
  - ris_idx: validate range after of_property_read_reg() and keep u8
    downstream, instead of widening the call chain to u64.
  - cache-id sentinel: keep ~0U notation, leave cacheinfo.c unchanged,
    replace unsigned long with u32.
  - Convert mpam_get_cpumask_from_cache_id() and the cache/component-id
    variables from unsigned long to u32.
  - Fold the device_node refcount fix (of_node_get()), reviewed by Andre
    Przywara in RFC v1, into the DT support and memory-controller MSC
    patches.
  - Drop the "clear mask on error" patch.

Previous versions:
  v4: https://lore.kernel.org/all/20261028-mpam-resctrl-dt-knp-support-v4-0-bdda1e445cba@oss.qualcomm.com/
  v3: https://lore.kernel.org/all/20261008-mpam-resctrl-dt-knp-support-v3-0-35196c2b43bf@oss.qualcomm.com/
  RFC v2: https://lore.kernel.org/all/20260914-mpam-resctrl-dt-knp-support-v2-0-bf6645bb2f65@oss.qualcomm.com/
  RFC v1: https://lore.kernel.org/all/20260811-mpam-resctrl-dt-knp-support-v1-0-ea6397bead59@oss.qualcomm.com/

To: James Morse <james.morse@arm.com>
To: Rob Herring <robh@kernel.org>
To: Shanker Donthineni <sdonthineni@nvidia.com>
To: Ben Horgan <ben.horgan@arm.com>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
To: Reinette Chatre <reinette.chatre@intel.com>
To: Fenghua Yu <fenghuay@nvidia.com>
To: Jonathan Cameron <jic23@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Gavin Shan <gshan@redhat.com>
To: Johan Hovold <johan@kernel.org>
To: Conor Dooley <conor@kernel.org>
To: Yin Li <yin.li@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>
Cc: Drew Fustini <fustini@kernel.org>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>
Cc: trilok.soni@oss.qualcomm.com
Cc: aiqun.yu@oss.qualcomm.com
Cc: ganapatrao.kulkarni@oss.qualcomm.com
Cc: Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>
Cc: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: driver-core@lists.linux.dev
Cc: devicetree@vger.kernel.org
Cc: Ping Li <leeonion.muyu@gmail.com>

---
James Morse (2):
      cacheinfo: Expose the code to generate a cache-id from a device_node
      arm_mpam: Add device tree support for MSC probing

Rob Herring (1):
      dt-bindings: arm: Add MPAM MSC binding

Shanker Donthineni (1):
      arm_mpam: Add support for memory controller MSC on DT platforms

Yin Li (2):
      dt-bindings: cache: Add qcom,nord-l2-cache binding
      arm64: dts: qcom: nord: Add MPAM MSC nodes for the L2 caches

 .../devicetree/bindings/arm/arm,mpam-msc.yaml      |  66 ++++++
 .../bindings/cache/qcom,nord-l2-cache.yaml         |  87 ++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi                 |  72 +++++--
 drivers/base/cacheinfo.c                           |  17 +-
 drivers/resctrl/mpam_devices.c                     | 233 +++++++++++++++++++--
 drivers/resctrl/mpam_internal.h                    |   2 +-
 include/linux/cacheinfo.h                          |   1 +
 7 files changed, 437 insertions(+), 41 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20260731-mpam-resctrl-dt-knp-support-c15dcc3a4a98

Best regards,
--  
Yin Li <yin.li@oss.qualcomm.com>


