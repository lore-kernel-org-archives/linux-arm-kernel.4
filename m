Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93C1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:43:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1qXpshsH;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tT7wMwc/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=y2gcF4KlhrKR39SqCfjGGmV2RP4Rd5HVdV8u/OcJi8Y=; b=1qXpshsHDQlX1weMFialf8TfvX
	kgAfg4eZsVUOt/p/ZNtLtD8flHNkqmjW/61DpA5OLHwTMYXXDenGiW0rjaIpiUka3RD6dUF0d7biJ
	8sU9U+YfV2zYjkup6+HSPa1Op1b12vXCh/nTGZP7M1bITzPuikYyJ75MG4qy1gn3xBlwG5Y+it/8I
	5jRoHEYDP0a6KaV9JQinyKzEpAIK0utb9XE8OBnkacmJ4t8DMCsRfuqXiimNdQtrZDCpdNcPv4ck1
	D8AQhOVaHzizdyQfwRfcwh6uHxHKr58xtfTnpmDuK6Tr9OR/spvhrecxg8JcEVbTM8oYHx+F2aeIP
	aOQYcy2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfMO-0000000FZ4L-1Q4o;
	Thu, 10 Dec 2026 14:43:04 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfML-0000000FZ3c-3l4e
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:43:03 +0000
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUAM71847725;
	Thu, 10 Dec 2026 14:42:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=y2gcF4KlhrKR39SqCfjGGmV2RP4Rd5HVdV8u/OcJi
	8Y=; b=tT7wMwc/BmrqwZYE9b6M5KA0lV30YcaZANo9y5cbIauh2TgZAwvywDL3d
	fFycJqo+EQheEg/cTtdmkV3Yh5lTnvmtnuDqHPaGOdQuG59riYPrp+ZdAh9wPcJU
	zSalii8SHeId6CIdZ/YrZqFX8ppGDsCxOklLf+wnb0jGUyDmpX8vFq9GLr1D2Q0Y
	/6yze/aO9ov8uR1uTPViIrROmnIKoaZV5ItI0g9ak+WmduyeMXvZx+7+m+e5EZEz
	KeMTZB6KNb9PvTGRCy4IV1AeNpWCwuUnbzlgUkHFRq6e+bqEq/f0VmE6rlPhAZG1
	9yvxBDR7B/ThTunGWNNwl3AwXonag==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9r1q8n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 14:42:50 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACCXbM1052802;
	Thu, 10 Dec 2026 14:42:49 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6e6uy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 14:42:49 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAEgma121299842
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 14:42:48 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2E59B5805D;
	Thu, 10 Dec 2026 14:42:48 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F2F3858056;
	Thu, 10 Dec 2026 14:42:47 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Thu, 10 Dec 2026 14:42:47 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id BBFB9160E61; Thu, 10 Dec 2026 15:42:46 +0100 (CET)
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
Subject: [PATCH v2 0/3] Add arm on s390 accelerator driver
Date: Thu, 10 Dec 2026 15:42:34 +0100
Message-ID: <20261210144240.351272-1-svens@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: J-pnBNYlXtO0ouMP-q5XuKZviMhlNvFk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX+GeH56SngjqI
 +5QK/J7EEcRtcL7HvFEiJkmUG0OK/ehggttYF6NhDG7sYjmEXn/Ety4LyQlIL2tMRSNFm0LhrsF
 f6t09RgNI0ugki+KvbcZOz1g667kIe+9p+0aX1pwRjoHfxIw+YrtiYXgEAf7Aa3mrOs4FDogU9y
 NNXzFAa9QH1chVb5CZIKBbdzSlufgSvCt75Ucxee8kmxNZ9EytXASxt6YNKz3cgoHw2r2FGfESI
 MeYZLUkQcPdEUg/EuyLlIEmQxy0eHi3tQboBNeR09ZEBKsxM5rd6835tYjwcGTD1WL4MtMWuDl2
 B0n1aZy/y/t1iw5s1ZKpzsOR8Q7JEkSP7bDlcYnbI8MCMAPZJdv9fc5hOM1XhqI5rB+8KqwGRs6
 zvG6fX5jGSjw/Te9zWbPXexDTC3y6sL4g6TkCOF4MBlCEUVwsXc/21i6QK93kU5AX6OfWAzVj6n
 n3a935qzz9Aak9qRJQA==
X-Proofpoint-ORIG-GUID: J-pnBNYlXtO0ouMP-q5XuKZviMhlNvFk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX/wIaskwsPgKQ
 pUkNPS2oRaMVrDDxZ27+rTodgZGamxmgnPB4AbMLkdWHNz6OAyQ70Ss3BtbANsSpc4OccY0Je7D
 qf1QsJtla7TCdKKkya+CYfDtm4XhctY=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1aba6a cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=x4KQLNp-_IZII64knqQA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100057
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_064301_942257_1E9D9C92 
X-CRM114-Status: GOOD (  20.84  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
  dt-bindings: firmware: ibm,arm64-accel: add yaml documentation
  drivers: firmware: add ARM on s390 accelerator driver

 .../bindings/firmware/ibm,platform-accel.yaml |  37 ++++
 MAINTAINERS                                   |   7 +
 drivers/firmware/Kconfig                      |  11 +
 drivers/firmware/Makefile                     |   1 +
 drivers/firmware/platform-accel.c             | 204 ++++++++++++++++++
 drivers/iommu/iommu-sva.c                     |  33 ++-
 drivers/iommu/iommu.c                         |  21 +-
 include/linux/iommu.h                         |   8 +
 8 files changed, 314 insertions(+), 8 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/firmware/ibm,platform-accel.yaml
 create mode 100644 drivers/firmware/platform-accel.c

-- 
2.56.1


