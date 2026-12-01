Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FB8606A339
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 09:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WwzXo8ej;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NlVcEE85;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HlverHva
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=C2Y8vhEYS78mkFbjzTPw1EK+fn5zq5hy0cksVWsiB2A=; b=WwzXo8ejqjsZriJTqy906CsQSb
	xBXhwr7K0BwE0Y1m7VAGqe7OIhgMoMZvBKP2E/uZokXg2wKSy8cpppwYr9X0bE8Ldt4Wcy4ELzMK5
	D08pGElSnXnzmvaj0ajZgQFLNMxEmZWmzDR9mOeL9A4OxvVTZDkGF2WgSyNAPmO1oIJO1CqM9WaMN
	O6yCrECS82QSdgVFR/rx3SBPH/5zZxxoyQQrS2QAF92R2EGuZPtGXtMyobpxoR8ame2xXWsczPFpn
	s+27/jmjTG+JatdIOyGgILAM5NNnVEGZHVu4C6JRLEWmbsKwAmQsXfmy5ux/wXGCZpojuyhX4J1ey
	Qj6U3zww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKJS-00000007Dnx-0GlG;
	Tue, 01 Dec 2026 09:38:14 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKJO-00000007Dn5-1rRj
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 09:38:12 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18InO62580312
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 09:38:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=C2Y8vhEYS78mkFbjzTPw1E
	K+fn5zq5hy0cksVWsiB2A=; b=NlVcEE85fpykWGQ0/h580EyEPREwL8tl2Rg35a
	H/9l/EoQ0nqbrpJ2jLCx4q+H4YxJd9Z8+vn5/szCBXpqKsDaBnJS81IYXPdZlYtc
	q9kVhJGfkj0dG5049OODoJri8lTs3k1OEEHW5uI+oKsft4pEId/vhmoCMwvRtnC+
	ixix6Dp2AxcQY047uHHwcbySntIkGgFvQrtmpI8rx8jMKVNtndAgprcJJjcWCrqR
	o6XKc/qu8ijapqotum7mKZeXgIQkyuiAOTc0+hHvXU4bUPz8Lc4hyNCXu2ifUYTO
	KbqLtuhkK8+wECsregdFeUR1psvxUb/0Cy4XUTPqlYo4KXaA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3krcd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 09:38:09 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3ae19907a31so11421794a91.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 01:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117888; x=1796722688; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=C2Y8vhEYS78mkFbjzTPw1EK+fn5zq5hy0cksVWsiB2A=;
        b=HlverHva+7lBgoOPCgoOtQF7YYNXKAlF4tsXBKUarriH8rOagL3hSBfTGBGJtixz8/
         0tjnVBvH54P7d/AHZBTyH6qgRzFnxeHAcDvYtjeo8RIJ2dE7+66OZ67Qf7mnN0Ns5+iM
         hzoJrQ3plgntBn3bVR6D+/W5gXPqLXtXgXDPa4uZEffVK9gGVDBjYErDHbjE4qPWi8Yb
         Vh9cE/UvSZWVRAME40n1uN8E9P9fLAYXwSROkZzwD9TGqf+XiKgBj5m1XtZbU+/Q3SxQ
         LIjcKzlwc7Dz2Qj0lIauv2dyUSZpIEDL5vU7fyZrfWaRy6O7W5epPUiwOwyzn4qQmin/
         F5Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117888; x=1796722688;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C2Y8vhEYS78mkFbjzTPw1EK+fn5zq5hy0cksVWsiB2A=;
        b=nURUOcl9d0jEJkmi0uUemUT8iuGnEJvfCYGTAO5iv2AvqdvkXIT8HyYO+Fn11MIm39
         O+xxYVwzFWCzBGWjE44Ih8RMZccgdjTEMMxO1auNLq23enkxwtNcHvpANCwPxov3saME
         59rDMm/uwmUwNHakqJWNZyE5zsTBhOfnpxHZjiAPjvxeejlfTWybKU25BBR6GFAe45RM
         CNE06YlguXfkG4ljNWjVMC+b4R8vgqQUF2+emc4p1v5qm/mp8cklDYx5XWBNaBzp1FKK
         usqtaIF2/NVD4jcH5Pt+iXZdV0INWnR5T95xdKize+jM3jWh8z+57Oy2zmGWCACRk/N8
         2pJA==
X-Forwarded-Encrypted: i=1; AL+hErGSs377XEN8Mkt/Cem4b9zAhhX4WHh2TGNgPJaMQacvvn+nJi3SGn6KWWto1Za3tjPjkyfSK+l0PVOOp8PSPSww@lists.infradead.org
X-Gm-Message-State: APuU4Z+d5N2dOml0v1dSRM+4z14rWgcETeY3zbwTVj/X2sq/Vb4DHw9i
	U30fvgzAWAqrXTr4WcJLgUHJfv+qiinZQFIEItvkHRW3ix4xgCBi/FXKnUTRIHg6eKGgHaRrTio
	aYf+FOw0NhFsDkTOywKjv65502iIDvz6dzmhumYQsb1544Rw+l8yiZuOcJSooPTTl+SvDvBh70Y
	BET6mtJJjMvQ==
X-Gm-Gg: AZFdTZcuGvZs7DmvAHNVqJwE/EUEJ3R2RaKunGDFYnZmdX1RaloKeMARGe6DQy0hvIx
	QgGv0iZMgXrBe6PNI2d3g/Yr/2gBeNEZsDg0s0grfg7xPsvBP1x0n1cO6/00Z4/v2dD6hR8Ueow
	PJDl3TKLrnWTW9ASaw9fTfDWJD5QgtEqDeXgeJHn3RIwCS1MdpQgnhm5P+zqIhulgr7iEDdDQY2
	tFteGDksJWwgH8ZbPQFPTVFcexAUF8XM5/RMOi/bf4PgucLRYWO3Fnvg87D5BFFSIr7AMpOvt6T
	FmsCCb07tB8QOCyVBeMBwVzRXIi14sOi7mH+oyNJ9lDn7zGH6kAfYxIjYZEBHKnfkru9PltEJ9w
	Yn78bMtBjWRlHsi0GNLyxOjBbAA0ykWZ3bPi+JIrcwcqvH470UXbWv6dxRliIogZGmg8ZEJPKBJ
	ql7aignck=
X-Received: by 2002:a17:90b:5350:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b41c93b4admr23660013a91.27.1796117887981;
        Tue, 01 Dec 2026 01:38:07 -0800 (PST)
X-Received: by 2002:a17:90b:5350:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b41c93b4admr23659991a91.27.1796117887428;
        Tue, 01 Dec 2026 01:38:07 -0800 (PST)
Received: from hu-vjitta-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7c6513sm28361475a91.4.2026.12.01.01.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:38:07 -0800 (PST)
From: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
Subject: [PATCH v6 0/3] iommu/io-pgtable-arm: Add ARM LPAE contiguous hint
 support
Date: Tue, 01 Dec 2026 15:07:10 +0530
Message-Id: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAEaVDmsC/33Py2rDMBAF0F8JWldBo7ey6n+EEvRyrNJYjWWbl
 uB/r5wu3IXdzcCFO2eYByqxT7Gg0+GB+jilknJXg3w5IN/a7hpxCjUjSqgkEjRO+XYbLz53Q7p
 e2tQNWIGN3EDjnKCo7n32sUlfT/P89pvL6N6jHxZoabSpDLn/fh6dYOn950+AAXNBqBUmSqb1a
 y7leB/th6/dYx1oOTPRFVIUtiBaIUO8YmA5gGQ7EPsL0S2IVQiIocxKzTiHHYivkCZ8C+IVCsp
 yFYMIzuy9JlbIbL8mKhRV4wJ4phQPG9A8zz9d7Gzg7wEAAA==
X-Change-ID: 20260618-iommu_contig_hint-71ae491fbb52
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        Prakash Gupta <prakash.gupta@oss.qualcomm.com>,
        Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796117884; l=9079;
 i=vijayanand.jitta@oss.qualcomm.com; s=20260301; h=from:subject:message-id;
 bh=NadyK2Zs9pz6OIYmIozD1K+cDbScnEHF8mURwGOEj0g=;
 b=Sawt+9aKUkAccXHvwW4Exq+NLoZ624HRLF9IVgrQS9WfNP/qBixxEhgWCvvWEveg72APpRE/B
 +p9xda4X0p8C54Sjm9DlLCxN5pMFUglcikFk9ymSIc/eG0jiPZMX6WQ
X-Developer-Key: i=vijayanand.jitta@oss.qualcomm.com; a=ed25519;
 pk=Lpi7Cs3wHe8KZtqvyci7FTOLzsKpEHKGCaPNZw+1zRI=
X-Proofpoint-ORIG-GUID: mcf8nPoEUkPexOiUnAC2A-rJQt2BL4iu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfXzNUJdYGZYtno
 tLNv+0qhWNoT0covtLMI+SnxqMo1zqgpSubOlIlSkwH/rHDirtZ7WPfA8t1ZAJ5czoy1AQBP+2o
 RAgRWZTTApASJ4778uNyGZvofiJuo87ZOWuBW4IFWGdJPqG0nVqUBBYXYE2KCOFtcc0UVN2IvFv
 3QeT/86680+xCUxlrjFe9L0K5ZtEtRuH7jlI1EI1W3nniIkm0GWd719pu5I2mCVnTlYv0DSj2SR
 F7/7j/AkIDI5FmW0ae9No5LRAV4/janV1umdRVVuLh95Pezfb6rLC2j6FWXCKR463k38NAV/ZSc
 0Sf31sD78bSmRQxzTOf3at2+EJQtPyEJZ9HSL5r11wYTVLSjMn0wVqcwa+upw9s0iYD2P+t2poD
 AF0VZW7LLWWZHuA0zMgi7Nec7NM5bl85Uc+fA3qnFcsL+57F7o7RtSjMN01NI//CQRwfK5SN2JG
 THCp224lVjtA/5f7RIw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX6RWplJItf95s
 5qgztwKbB+GuxdqRuzYtzpKb731LtUUd4kMtkIW3l6oZiP7cHFndcUoDUzvNe9GDZZbZTtRXCN4
 JlHigX23WCc3lCLUv8UiGZNn4Jq//a8=
X-Proofpoint-GUID: mcf8nPoEUkPexOiUnAC2A-rJQt2BL4iu
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e9581 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=7CQSdrXTAAAA:8
 a=tA7aZXjiAAAA:8 a=JfrnYn6hAAAA:8 a=TQqcnezuSvLizHYLgT8A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=FO4_E8m0qiDe52t0p3_H:22 a=a-qgeE7W1pNrGK8U0ZQC:22
 a=kIIFJ0VLUOy1gFZzwZHL:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_013810_783974_8E678CC8 
X-CRM114-Status: GOOD (  23.10  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: iommu@lists.linux.dev
Cc: linux-kernel@vger.kernel.org

This series adds opt-in use of the ARM LPAE contiguous descriptor hint for
Arm SMMU page tables. The hint lets the translation hardware combine an
architecture-defined aligned group of adjacent leaf or block descriptors,
increasing TLB reach while retaining the native descriptor representation.

The first patch adds the generic ARM LPAE io-pgtable support. It exposes a
positive, default-off quirk and derives effective CONT mapping sizes from the
selected native granule. Exact effective-size map and unmap requests expand
to the constituent descriptors, all carrying the CONT bit. TLB invalidation
continues at native descriptor granularity. The implementation rejects
partial CONT-group unmaps, while allowing an aggregate native-size unmap
when it fully contains a group. Hardware dirty tracking disables the opt-in,
since it can update attributes of individual descriptors.

The second and third patches enable the audited opt-in for Arm SMMU v2 and
v3 LPAE page tables respectively. SMMUv2 limits this to version 2 LPAE
formats, leaving v1 and ARMv7s unchanged. SMMUv3 enables it for its S1 and
S2 LPAE tables; ARM_HD retains precedence for dirty-tracking S1 domains.
Panfrost, Panthor, and Mali LPAE do not opt in and remain unchanged.

---
Changes in v6:
- Replace the internal CONT-range promotion scheme with an explicit opt-in
  IO_PGTABLE_QUIRK_ARM_CONT_HINT and advertise effective CONT sizes through
  pgsize_bitmap for generic IOMMU page-size selection.
- Expand effective CONT map and unmap requests into native descriptors;
  retain native-granule TLB invalidation and allow native-size aggregate
  unmaps only when they fully contain a CONT group.
- Disable CONT when ARM hardware dirty tracking is selected, since it can
  update individual descriptor attributes within a CONT group.
- Add separate LPAE CONT opt-ins for Arm SMMU v2 and v3. Keep Panfrost,
  Panthor, and Mali LPAE unchanged.
- Link to v5: https://patch.msgid.link/20260921-iommu_contig_hint-v5-1-e7fbd1c3774d@oss.qualcomm.com

Changes in v5:
- Keep CONT sizes that exactly span the configured IAS or OAS, allowing a
  valid mapping at address zero.
- Derive CONT sizes from the architecture-valid base page-size bitmap and
  constrain the final result by IAS and OAS, replacing the bespoke
  arm_lpae_get_cont_sizes() helpers.
- Guard CONT-size expansion against 32-bit overflow.
- Let callers select exact CONT sizes through pgsize_bitmap, and remove the
  internal prefix/group/suffix promotion path.
- Reject a partial CONT-group unmap before any PTE is cleared, making the
  rejection a complete no-op.
- Link to v4: https://lore.kernel.org/all/20260804-iommu_contig_hint-v4-1-d7a47ed5db98@oss.qualcomm.com/

Changes in v4:
- Merge each run of consecutive aligned (or consecutive non-aligned)
  num_cont windows within arm_lpae_install_leaf() into a single
  arm_lpae_init_pte() call instead of one call per window. idx and
  paddr both advance by block_size per entry, so once a window
  qualifies (or fails to qualify) for the CONT hint, every later whole
  window in the same call does too - collapsing the common fully-
  aligned or fully-unaligned case back down to one call, matching v2's
  call count without reintroducing v2's alignment gaps.
- Fix min_t(int, pgcount, max_entries) truncating pgcount (size_t) to a
  signed int in both __arm_lpae_map() and __arm_lpae_unmap(), which
  could go negative and spin the caller's while (pgcount) loop forever
  for a large enough single request - especially reachable now that
  pgcount is scaled by num_cont (up to 128) for whole-CONT-group
  requests. Compare in size_t via min_t(size_t, ...) instead; the
  result remains bounded by max_entries before being stored back into
  the int num_entries. Reported by the Sashiko AI review bot on v3.
- Stop short of the offending entry instead of returning 0 outright
  when __arm_lpae_unmap() detects a misaligned CONT group mid-loop.
  Earlier entries in the same call may already have had non-leaf
  sub-tables torn down and freed, so returning 0 both under-reports
  the actual unmap progress to the caller and skips the bulk
  clear/gather for those already-freed entries. Breaking out of the
  loop at the current index lets the existing post-loop clear/gather
  path handle entries [0, i) correctly and report i * size unmapped.
  Reported by the Sashiko AI review bot on v3.
- Link to v3: https://lore.kernel.org/all/20260722-iommu_contig_hint-v3-1-10923a683441@oss.qualcomm.com/

Changes in v3:
- Collapse arm_lpae_cont_ptes()/arm_lpae_cont_blks()/
  arm_lpae_cont_pte_size()/arm_lpae_cont_blk_size()/
  arm_lpae_find_num_cont() into a single arm_lpae_num_cont(size_t size)
  helper, since leaf/block/L1-block sizes never overlap across granules.
- Fix arm_lpae_pte_is_contiguous_range() never checking that iova/paddr
  are aligned to the contiguous group size, by removing it entirely -
  __arm_lpae_map()'s new arm_lpae_install_leaf() helper scans for
  aligned sub-chunks and independently verifies paddr alignment for
  each one before applying the CONT hint.
- Fold the CONT case into __arm_lpae_map()'s existing size == block_size
  leaf path instead of duplicating arm_lpae_init_pte() in a separate
  branch. A request whose size exactly matches a whole CONT group is
  normalized down to block_size/scaled pgcount so it reaches that path;
  arm_lpae_install_leaf() then walks the resulting range in chunks,
  tagging only the sub-chunks that are both index-aligned and
  paddr-aligned to the group size, since a single map_pages() call at
  the plain block_size can still contain such an aligned group midway
  through a larger, otherwise ungrouped range.
- Replace the unmap-side WARN_ON_ONCE(!IS_ALIGNED(iova, size)) with a
  check on the actual ARM_LPAE_PTE_CONT bit of the PTEs being cleared.
  The previous check incorrectly warned on any unmap whose size
  happened to numerically match a CONT group size, even when the
  underlying PTEs were never CONT-tagged (e.g. because the original
  iommu_map() wasn't group-aligned), and even though iommu_unmap() can
  legitimately assemble such a size from multiple independent prior
  iommu_map() calls.
- Close a leak where ARM_MALI_LPAE would gain CONT-sized entries in its
  pgsize_bitmap despite the format having no CONT bit, by having
  arm_mali_lpae_alloc_pgtable() set IO_PGTABLE_QUIRK_ARM_NO_CONT_HINT
  internally rather than special-casing the format in the shared
  arm_lpae_restrict_pgsizes()/arm_lpae_get_cont_sizes() path.
- Gate each contiguous-hint size in arm_lpae_get_cont_sizes() on whether
  a single group actually fits within the configured IAS/OAS, so e.g. a
  16G level-1 CONT group is never advertised for an IAS too small to
  address it.
- Link to v2: https://patch.msgid.link/20260721-iommu_contig_hint-v2-1-90c731a41163@oss.qualcomm.com

Changes in v2:
- Extend contiguous hint support to level-1 (1G) blocks for the 4K granule,
  adding a CONT L1 (16G) grouping alongside the existing CONT PTE/CONT Block
  sizes.
- Replace the compile-time CONFIG_IOMMU_IO_PGTABLE_CONTIG_HINT Kconfig option
  with a runtime quirk, IO_PGTABLE_QUIRK_ARM_NO_CONT_HINT, so SMMU drivers
  can opt out per page table instance instead of at build time.
- Simplify __arm_lpae_map() to program the CONT-sized block directly via
  arm_lpae_init_pte() instead of recursing into the next level with an
  adjusted pgcount.
- Reject unmaps that are not aligned to the contiguous group size with
  WARN_ON_ONCE(), instead of clearing the CONT bit on a partial group before
  invalidation.
- Link to v1: https://patch.msgid.link/20260618-iommu_contig_hint-v1-1-4502a59e6388@oss.qualcomm.com

Changes in v1:
- Initial version.

To: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: iommu@lists.linux.dev
Cc: linux-kernel@vger.kernel.org

---
Prakash Gupta (1):
      iommu/io-pgtable-arm: Add support for contiguous hint bit

Vijayanand Jitta (2):
      iommu/arm-smmu: Enable contiguous hints for LPAE page tables
      iommu/arm-smmu-v3: Enable contiguous hints for LPAE page tables

 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c |   2 +
 drivers/iommu/arm/arm-smmu/arm-smmu.c       |   3 +
 drivers/iommu/io-pgtable-arm.c              | 120 ++++++++++++++++++++++++++--
 include/linux/io-pgtable.h                  |   6 ++
 4 files changed, 124 insertions(+), 7 deletions(-)
---
base-commit: 3f2425f5b5bbbdd991ca9cdfd5502e68d8895998
change-id: 20260618-iommu_contig_hint-71ae491fbb52

Best regards,
--  
Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>


