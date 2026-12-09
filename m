Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B43606A336
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 10:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Esoqxb+o;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SqShcGWh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j+Tss8Nj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VjTalL9/wZjfcHCYZlSN8oHjizUM7JDKmGx88XcU2jY=; b=Esoqxb+ot5tBHW3t3kFaGnjPt8
	eikFiOBaOSwWj5fWJhNqlhygJC8kV4bOMzhbKBCtABW0SEfHCMo3NBtvrXdVG7TE7PoU9Z24moWZX
	52UXj4QcDv/k5hOSuC4DdmRZUv9E7YRnLxvL1skfjuF29a4zTvL/KrfvHZPzICkKxE2obiZ7YIrvo
	1v6EqOyhjHthSvL3myD9ZXz7cI/EQUGibUYNEd6sE1qmmVyQQ03Y/xwIi0KoSb0QUWchtrVXLxnne
	ZKvKPb4UQB7pYyGMikWF2ApRuexQknUyXjWEE/o4ywx4ywdK2KefQB2GtrqBkeJFha2gwc4SctP2F
	NLLYPiDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEUs-0000000BTwE-2kds;
	Wed, 09 Dec 2026 10:02:02 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEUj-0000000BTuB-02Ii
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 10:02:01 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97asUs2697866
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 10:01:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=VjTalL9/wZjfcHCYZlSN8oHjizUM7JDKmGx
	88XcU2jY=; b=SqShcGWhCdYAwxxFCFi8fgPnn3lhWDE2BueHzoNWHrfQ+obZPrV
	jrWRIOf6qXZHUONflrzkogC+AgYV2L51hchT4cXOydmigCjQ0x5tRxS0enD0cjrc
	kTSKfiqAid0Oui7CpiO6ECgNPybKu7c1U9p5WfJIVZZWpxvV9V3z9jPXNt/EeDou
	/HxKXAz/HD6ZIiVgO3o+Fa2nmgMQINBNvS+LfR4Mr8mqL37cARKYWjFpFt8jmLlU
	WEwbWAL4HBIf06MEeVrB40dvJfzXgVXSvJJ2zsJRULU4KYu/RDuSxNl23zVzLlHq
	lwA0fNC9rSOd27qVnCFuC1jt918k5fO95Qg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173rwap-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 10:01:40 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso1581193eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 02:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796810500; x=1797415300; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VjTalL9/wZjfcHCYZlSN8oHjizUM7JDKmGx88XcU2jY=;
        b=j+Tss8NjT8qcFDWV//Bh2H3bMybZn0s/eZMIZlpEj85V+D9xDuh336iSpatACtciEv
         wWRhEB65xG7tfKa8dodwssgm33HuSwi0g3AgZMMzra1qng3XFQg7aNgf5BAWcT7X0MNr
         0d5v1F6hyNIovbBCJzTSdFlyccjmpff8MIQBvJk2EIUA4/UyxDqbCkidZ6ZvPWyw32MS
         RiwnI0ngyMVT+xENKpaqxNAmDW18IaGoTvvwviHktIMV3UZ5a+HEJu2U0yMPwfu8OgQn
         rvSXPEjJy5TuRiPZCYLZ5p5vicCljN1rmbNv+9fEXekK/3mNkqK//sqJVrpYM91j37BP
         AYWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810500; x=1797415300;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VjTalL9/wZjfcHCYZlSN8oHjizUM7JDKmGx88XcU2jY=;
        b=P1CPRp+BunlVmoUdd6rnRuk+F81psSlSBRZftDgLse1nh4URoyR/17PSo5b1rhlgFG
         C0Ad+310zdHRU082hm/hlENeK4JYw9JoBieyfsY5qS3fzzkzF/4YHpdUvjavPkk64lP4
         w6DvDjj5Jj1i4Wg6tIP60yM9jrSaMwoHa5NtnoczxHnsnnWDgBxu4ZzACB87U2knxk6T
         lwkVOmN+mEsgWwMlCqN9hxkXZwnr1SwQDF1tCXT4Vi9IqntsA9qHQDU5ssABRsoS1j5K
         piaTeTYDfN4T2I4puIUVNXYZ53obQNt/vtTwMyGy+8zzusU2HkDm5zPSMDGbYLIbcQkT
         y3YQ==
X-Forwarded-Encrypted: i=1; AL+hErF+WE0rHZhOUybQKSPJJLYnrucfW6EpGHn0zzo6bUIuORoPk7I6isZSiUvmy03dzxKWDGtzUXZItSq5ZGVHX8qm@lists.infradead.org
X-Gm-Message-State: AB4q+uEc6ZUWQ0ikyzwY/zQ/OLit2mi1FSvlhHEQlH8c/Cve0UUYDJi5
	2rkp0UKwZSt7Ui5qxC0qYZ3BT8wp/N5+7uAbO8W/d7oytKNGAbejKy/jwYmQ5RppS9Dau8dyIsn
	zuMtuq2RgpK8eXKvNUjUYrEXzRID5VSFJ1Ei0vSR+SjPyKPxca4dfqTWQ6D7XuJRfQO7+kxAmVe
	s7XA==
X-Gm-Gg: AZFdTZcK0CIBBCXfgtOZfRnRIiGySfgfiJRvdTmQNil7HH9nrR/5zeLFsgcO7hrwdji
	5qZxnRylTAHfoJa2Eqs37KLP7WQLKdsA0pePNZz5NO6mHwTuJMbJ5GpwPsyFcksRCUdFXCkhEMT
	jj54EkW6XSl8juCeYytKCUd+3RFVw+xR2/74gMBEVurNlrVo/hFdEa+h9/HyPI1rFag5z/KVvwH
	Dr1nXO1yPC9OTn14PRReOatT1wGxXC19MjIlDI/B6fPPo61+i8JW60sbdcSskpsfgCGiqAOeWcr
	q7m+WZ6F84pNoKsxdDFFUoSLCYUy/Rx2GevXeal0nJUihOzKbh5XnQVo9qFcQM08gR2y5ClVqme
	026XgoZhBgULvZxHTziOaWfwB0uOeXolF1Qjly9tZ2BENnZr/Dj1BxN7+qypEgd6FpXpSGnmSBT
	ZB0YRC5V7e6KsQqvr00snAXk0J5+W8j+IrDeDyn1zMytwO4KSnoKnZvgH36BGCrJYO2A==
X-Received: by 2002:a05:7301:d813:b0:387:3dd4:e79 with SMTP id 5a478bee46e88-389bc3777b0mr1667113eec.26.1796810499398;
        Wed, 09 Dec 2026 02:01:39 -0800 (PST)
X-Received: by 2002:a05:7301:d813:b0:387:3dd4:e79 with SMTP id 5a478bee46e88-389bc3777b0mr1667093eec.26.1796810498822;
        Wed, 09 Dec 2026 02:01:38 -0800 (PST)
Received: from hu-nirjroy-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm7061063eec.21.2026.12.09.02.01.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:01:38 -0800 (PST)
From: Nirjhar Roy <nirjhar.roy@oss.qualcomm.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
        Mark Rutland <mark.rutland@arm.com>
Cc: Gavin Shan <gshan@redhat.com>, Linu Cherian <linu.cherian@arm.com>,
        Anshuman Khandual <anshuman.khandual@arm.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        ganapatrao.kulkarni@oss.qualcomm.com,
        jonathan.cameron@oss.qualcomm.com, trilok.soni@oss.qualcomm.com,
        ashok.raj@oss.qualcomm.com, nirjhar.roy@oss.qualcomm.com
Subject: [PATCH 0/2] arm64: Add Qualcomm Oryon-104 to BBML3 allowlist
Date: Wed,  9 Dec 2026 15:30:52 +0530
Message-Id: <cover.1796810195.git.nirjhar.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: mM302A5uFpZcUPr15znjt6uMLFUpcC6G
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b192704 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=qwDD1AnVIYUKM1UVAUcA:9
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX3HFevRFW/TuM
 uGPUSikUTZBCZsmsWx6/BGLp/wcCLkZiN3bvw8JsN4x8tPmTbzPWZtXgIK7CprNMPX4OXTNUu5s
 +uddOIIg8+sQMTM1LuembVh4EKIZ4og=
X-Proofpoint-ORIG-GUID: mM302A5uFpZcUPr15znjt6uMLFUpcC6G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX2DqSs8uBslxi
 Tx/MlgUB22QTmHVoxKf/KGSahiAfxtVNVKFkPMRTSTt+cpgQ3bIq7nxgOSFoRR4zxgPT3goGQBx
 NwpTNt/JHVRKLeBXYiYoZc32b3XcDgx+3wq+io1iSOoz2AN8m2Ie844hmlAVkUIEounc72QmS6z
 HLSEudFtM+qjYraFuF3BpNBb16CTWjeuYeXNr8lwEicEbM2AP2VY/eOB0g2KLZSFCUtsg1VdiFl
 blRUBvSySWzrTKXXgp6mtjgN7dxZZPrtG63k1dDBqp3sARefoH6C7S4A4VZVrGHihpnHvg3RhPC
 Yjc4Cs9cHf3gn1skc9XbNyekSsprh3ULBxhMEivglpHcUTxNRRgUdbvcYjF9Z5A7nxCX5zjQTc/
 Bl4heHCTJWisrGiqipmRXSFRzoSJpwju8IXAtRfQNMIxPJSjokVjsE3jEjhNSl9ffhWcD8QvajR
 2IP7O6v3gX4baS9+t+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090036
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_020157_449215_C3E1214D 
X-CRM114-Status: GOOD (  11.11  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Qualcomm Oryon-104 implements BBML3 feature. However, Oryon-104 does not
advertise this support through ID_AA64MMFR2_EL1.

This series adds the necessary MIDR definitions for Oryon-104 and adds it
to the BBML3 allowlist used in the C1000 data center SoC.

Nirjhar Roy (2):
  arm64: cputype: Add Qualcomm Oryon-104 definitions
  arm64: cpufeature: add Qualcomm Oryon-104 to BBML3 allowlist

 arch/arm64/include/asm/cputype.h | 2 ++
 arch/arm64/kernel/cpufeature.c   | 1 +
 2 files changed, 3 insertions(+)

-- 
2.34.1


