Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A90D7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VWVp2f0k;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YeEKvfiA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=X0De3a2uqi/I7hMLf1RuLpCgjUsHhGYKFMkS1mMGvHs=; b=VWVp2f0k5AYRuAEvgauYArxsyy
	fOX1mEi2SlHG3KrhkVP9q5/93QgTltx2FadHymKXT4WgYXepjdFFYTucqy6vT87sHXMuguBzuOg0v
	5d2qTjkVTQ3QZbucoXHBgBnJcQlslCdrAzhdif/342fudG/koi+KJqV3tvhvasjRJf5/Y5STSN8n1
	3RiEwSg1cMMXHtE/EaP6wwi6ynw5Qdobz29QuvmHjzm4VvTIiZ3SM0LjSRH1qQyJkDgWplhGMZWIW
	ZRlOcYUWmLByxnh1p8Wz/VqpPlxQsCENpP3LHVBJxJALgPtp2fMbxvpb4xzqDkvi5fzh2nG1pyYFE
	OWwszqFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCt5-00000008tNj-0Qyx;
	Mon, 14 Dec 2026 20:43:11 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCt1-00000008tMF-2ofF
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:43:09 +0000
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEJUOo22485379;
	Mon, 14 Dec 2026 20:42:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=X0De3a2uqi/I7hMLf1RuLpCgjUsHhGYKFMkS1mMGv
	Hs=; b=YeEKvfiAaC4iJCVJn3L+TMezeoiKSX/mdZA/7ofwnujbU5wp6FfCdZjHx
	dJIatWZg/h8cbQ8dul87zFEVDXYMGpfSF4d2zUFy4M5lX7YbEKwYBJJozs9QwDI0
	aGkoqYlW7C6oWG3/vLYg4QUVqwgNlktDEKE9fYxKrd8/2AJzcIwwlpmexTQ8HrPt
	ZGHhP2qB4dZjihTx9dJXniDOi4qxr6s6Wz9+pcsaPZOHRd/tmRbs1+oo1sl3KgbI
	c6vZ+v9UG9q5XjGkz1MLmQeb5d4PRnCo2wjokQyAf83uM7tdDoJ5iBH5/zn/HRcF
	AoQ4w1VNIcE85Dm0+NbtU0Y3sg3cQ==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbb1r3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 20:42:57 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEJJMRD1232157;
	Mon, 14 Dec 2026 20:42:56 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhgkppsb8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 20:42:56 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEKg1C515663642
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 20:42:01 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CD3F95803F;
	Mon, 14 Dec 2026 20:42:54 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 98FE55804E;
	Mon, 14 Dec 2026 20:42:54 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 14 Dec 2026 20:42:54 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id 25270161427; Mon, 14 Dec 2026 21:42:53 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Ard Biesheuvel <ardb@kernel.org>, linux-kernel@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>,
        Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
        Arnd Bergmann <arnd@arndb.de>, linux-s390@vger.kernel.org,
        Sven Schnelle <svens@linux.ibm.com>
Subject: [PATCH v3 0/3] Add arm on s390 accelerator driver ("ibm-sfa")
Date: Mon, 14 Dec 2026 21:42:43 +0100
Message-ID: <20261214204250.1165227-1-svens@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: F3zliWkQY4_8XHoRnxzYUpTiFsVjMsbp
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b2054d1 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=3f9mIDHCJTQkNOJ6ch4A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MSBTYWx0ZWRfX1210UXN/ZDCr
 sHrBpFsuuush9xy87Jg5dVrpPKhzYMG6K7u9OicbeCO63TgYr07JCPQ0TMpm9RjbjXU9vsbqGcv
 z90t4nE3b81SomHi2U3d99WyMgf6XJGgcpO+4L7NULYfTummihGsmPsfJhlfMsZia9D+F1fn/B1
 gE8wlBWG7B1+gucMGguDePPESISdGw/GS1CAVoVS/IzcTqaBYefNP8I8gciIcd9MsTk38qTdXf7
 W1kk3UOrhDy7JoatiSmfwiloV+nsaaSxBYC3r7z4u8S6TORTiEviYgFNjMvaXdIkYtIkNSa9Snv
 93znEpKZm3yXTDgbPs4tku6+EYl/8p9Qgv5K1j+0j1+W6chTtetuXZCgjaE/ZXq7av3cNx4THsK
 9Atw9G5ZgIn60lRKjtbynQKxLLWDWj4kzgZn3faAK9j3u1Xr3guccNyhNk//EI6MeYU7wazU42s
 7bA22xllEa8x0H0hlWQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MSBTYWx0ZWRfXy9Ow5l/KSBs3
 3Loid8FPtCvFjl1HXiPilpnsnxtl2iciMo/rSBoQBm0vQhZzYNZvwTf6ZqeAWd6N5o5zLWYBWFU
 FOtkApcZu6lW13CC5XYG3PatgP1b76U=
X-Proofpoint-GUID: F3zliWkQY4_8XHoRnxzYUpTiFsVjMsbp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140081
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_124307_955383_46FD16C7 
X-CRM114-Status: GOOD (  22.30  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Upcoming s390 machines will support crypto/deflate hardware acceleration
for arm64 guests. This works by providing a memory region to the guest
which can be written to via the st64bv0 instruction. In order to use this
instruction from userspace programs, a driver is needed that allows to map
the accelerator memory region via mmap(). Programs can then call
acceleration functions by writing a parameter block + function code with
st64bv0 to this memory region.

st64bv0 writes 32 bits of data taken from the ACCDATA_EL1 register together
with the other data. An additional patch is needed to make it possible to
use st64bv0 without a PASID. I agreed with Arnd that I send the patch
with this driver, as it is the use case for it.

NOTE: the patchset depends on patches 2-4 of the series from:

https://lore.kernel.org/all/20261203095703.655796-1-arnd@kernel.org/

Changes in v3:
- add cleanup list to prevent circular locking dependencies
- rename driver to ibm-sfa ("Specialized-function-assist")
- fix filename in MAINTAINERS for devicetree file
- select IOMMU_API
- don't mix guards with goto style error handling

Changes in v2:
- add missing dependencies to Kconfig
- set VMA_DONTCOPY/VMA_DONTDUMP
- add VM_SHARED check
- add page size alignment check
- unmap memory range on unbind/remove
- convert to mmap_prepare()
- use guards instead of lock()/unlock()
- syntactic cleanups

Arnd Bergmann (1):
  iommu: sva: allow SVA without PASID

Sven Schnelle (2):
  dt-bindings: firmware: ibm,sfa: add yaml documentation
  firmware: ibm-sfa: add ARM on s390 accelerator driver

 .../devicetree/bindings/firmware/ibm,sfa.yaml |  37 +++
 MAINTAINERS                                   |   7 +
 drivers/firmware/Kconfig                      |  12 +
 drivers/firmware/Makefile                     |   1 +
 drivers/firmware/ibm-sfa.c                    | 264 ++++++++++++++++++
 drivers/iommu/iommu-sva.c                     |  33 ++-
 drivers/iommu/iommu.c                         |  21 +-
 include/linux/iommu.h                         |   8 +
 8 files changed, 375 insertions(+), 8 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/firmware/ibm,sfa.yaml
 create mode 100644 drivers/firmware/ibm-sfa.c

-- 
2.56.1


