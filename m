Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FD2606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 11:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BBcA4os+;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jn6P7KBl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=byosGp94
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IkhNls96dK0wCRIBLLwZ3wgfHI36BobO6bAlxGd0F+E=; b=BBcA4os+OhwVAWuzAMSh43WDnZ
	jQ+XkGhGwiPOGd+xY0Zl67pYY/suiNsOaEM1fbYXpC8LWsufIlsDFwq4usFe9S9sISXIwDR2U1n9k
	5QkfOxR/ZRvh7I4deOvzAgh6aOG1tYCErDu8Fr1vKUWfBCa81AOjYGXBWKyL/QPveEZxiGGNGZqrP
	cM1s9h4px5QmZXrbzDgvDyIAPkfg8LdbPoFSZdM19T25OJA5cWppzFMPp7N3VFroRGcrKtBTlnEm3
	KeKrgZPRTjgilVQgSbDREHOeVBcKWK6EDQZqgCzqCHxkE8Bgl9ZroudQNfMv3F9ldmTbcOv/Mw6Wz
	g6eBZaLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVGe-00000003pRV-17e4;
	Tue, 29 Dec 2026 11:21:24 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVGb-00000003pR2-1YDe
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 11:21:22 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kRXK1538966
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 11:21:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=IkhNls96dK0wCRIBLLwZ3w
	gfHI36BobO6bAlxGd0F+E=; b=Jn6P7KBliS49pcfRCLDNgfkuscap4tJDUwrfzW
	yIa+xg/H0ZXvenmXes1YiEx/aFw0N9cCGxkBmIPSpQTM/KkOg7MFxY6kZFhVnnLw
	cnRWeFWY8xwaDxnlGA0EL0OWqmqqtLlRqFRvPV36uST5EpWHewD9RNYRbX17SjIq
	6yeO/BeCSw2drwhZQZskLQRoln0mqeJMjY0eSSDC/I/CPglbkXqjzv/GKnf7o+74
	ISxwdk4dXWdQO3ObOqrvGGOzRhyif58ilNnby1VQGy+DreSBzai7FcD1felQsX8q
	rkKQrL4zHoKfkI4kMmMvigyeOl5TXc4KJVKeBS1gbtP1Vbog==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuyd2qvx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 11:21:20 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f76b869f9aso83382025ad.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 03:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798543280; x=1799148080; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IkhNls96dK0wCRIBLLwZ3wgfHI36BobO6bAlxGd0F+E=;
        b=byosGp94jRiAJhXaBeoCgoZJ+jkZcn1kIRXgY7ubd5IU5zmHsJdJqPKHgoGyz39h8C
         2Wv2A07lFNQUADWBUTSZYUx/PvidXt6xf6Cq/KBU66b8+mY+fdYbAKbfR6JFvdfDWv+l
         ZVQzEvrizBTtOjQcGulQ5BZtXY7QIkLFJvZD6/D4ymX8k4g/6SK06GzLUM0RnWHQOmPV
         ct7egqeBtz1G+kihXxsB7E8YgiNHKPU9PgIsVblILoWHQ1Dz4KF2RHLsd8nwtW72FIsM
         7jTKh0Fx7JBUWRraLE56t6fRE5RXLSIGhmIW1LLdfCL/cXS3pru6P1fofs9+bMOS6Hyj
         wy7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543280; x=1799148080;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IkhNls96dK0wCRIBLLwZ3wgfHI36BobO6bAlxGd0F+E=;
        b=hFWLZDe/Hm78kFm8jKWL8bclX2I4hsGoNu9mNcO1rJnaIqwMiIqLvpWhUVVXSctsjN
         ep+s4kaubJQRehfXhfiM/sefTXsa3NLBJqwYT0gk9cpaAk087Ou822NbBy8WTf5xXnT/
         L4yBeTHSb2C4kpZpnR/ccu5hyFzREB1xgkxIkhWhIsX3PJOiY4O/CI8JrU4RqLTF3nji
         53/Fr3pMMNC7t53GPwasfz+I3mnvf7hJbKkY4s8H/CuyAG+J+frunIfaIiB+n9lS3Sye
         o6GCwXRI32fwS9fvhKvwm0TPcuFDp7P0J9O3QxjrUBRwOIU/bfRzL9d+LDL/77ih41dS
         G54g==
X-Forwarded-Encrypted: i=1; AL+hErHTMu6mjQiRkdI2CPCcUqKAmjHe9R2Rxh1HD1lY2fgx+5GCW7ilvjE2LO/Yf87RSUc8JXdWhjnsV4g31Hr2+Uzj@lists.infradead.org
X-Gm-Message-State: AB4q+uGUkJVQL4hiA3GprmFhJ1IkYtv5eBNihORqqMZ0S3WqU0Pqag8T
	N/RxdOt4fqDkUSJ81ZB3wB8tGMm/T52cPaq4/ReXXrkcxu22cupi8q8pcXJOTXSOaVTVb3TApkS
	D9U94nySglVqcwyzZXJOJAhxQ8SO5GV+nxiswEd6TfHc+qbT2zHi7n78vXti7eqTy0k2T8Kfl+Q
	CmFw==
X-Gm-Gg: AZFdTZdZowK8lKJ+tF+dcstUZ6hkjUYNC0epKqrj9SYpSpSTQjMDCHX+vcx8rA+a9ok
	eZB/5fLc5k4Eu5JXksSmukmCb24MxWjNqE+JalaU/d/rABAglL6W11/Tk8EMYXWKnufVlahu1WM
	zTHOB+ja31WuWxZOvQL2q/9C6uYXhXpSTSUQ+xER5f7H58U8GkRkyST0NySzYrPegC7VIGMgBwK
	blkUMHpfwEX3owYy6HC+T33Oklx3vZcnLcRIJUY3jj9OkIdSZ2IGFs+s6SwSq87D19RviFCkfGy
	9Unz5TtU4M7N6uMOyNBsEZP688o8Iz7Y26lTwCqOQE2F/nMKpYQyFodh5Ks3rKZdBKcokO9ztIg
	y0V0jtnIZwe5SR16NpZl+IiFStN8LnEBchVI4IEUxS/ACS2/WdeCQ1ueMfzW77wWez+X2dFk77f
	i2BHpmUWc28Zgdgdb/
X-Received: by 2002:a17:903:46cf:b0:2ed:8bce:aa38 with SMTP id d9443c01a7336-2f77210dd4emr195863385ad.3.1798543280260;
        Tue, 29 Dec 2026 03:21:20 -0800 (PST)
X-Received: by 2002:a17:903:46cf:b0:2ed:8bce:aa38 with SMTP id d9443c01a7336-2f77210dd4emr195863085ad.3.1798543279747;
        Tue, 29 Dec 2026 03:21:19 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7a4f45381sm113590845ad.14.2026.12.29.03.21.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:21:19 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH net 0/2] net: stmmac: fix tc offload RX stall and gated
 register access
Date: Tue, 29 Dec 2026 19:21:10 +0800
Message-Id: <20261229-stmmac_tc_fixup-v1-0-d3f8e69453ed@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAKaXM2sC/yWM0QqCQBBFf0Xusws6ZFm/IiHrNOYEbrKzRiD+e
 1s9nns5Z4NJVDFcig1RXmr6DBnqsgBPPtzF6S0zqKJjTXR2lubZc5+4H/W9Lq4h37TVYTgxj8j
 WEiUfv2KHIAnX/2jr8BBO3xb2/QNrmZeZeAAAAA==
X-Change-ID: 20261229-stmmac_tc_fixup-52a5804b7ccf
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Richard Cochran <richardcochran@gmail.com>
Cc: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, netdev@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Abhishek Chauhan <abhishek.chauhan@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798543275; l=2059;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=HmtOIKyADeMbsV2bRodwjMmZ/pWe/vtheFhzjz4Ip+4=;
 b=0Pb6kELZnfjC/ioXggpckKA1Ky587Kfbfrsc9aJXVHtQLnZpv+MY48fEP3O1/voSAeO13L5Ok
 hi9thJUfnsSAoGDjCA/jMtGgQoWdvLVuqgvQmsF9+CY6v44ITe0jmqO
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-ORIG-GUID: fRc97uYp3B2CB4eLqTMVsXNK1a4eyI08
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NSBTYWx0ZWRfX/ewLEahQcrYx
 Gcezj4LqaqQa9IeMNOBuL96UZhpONgq8CYFn8fi0zB9POrjXOFIMlVp64WYzvrII8RSkH6U6kIX
 kTqBkqpJTjPumFPMl8xQxqZwYszirJU=
X-Proofpoint-GUID: fRc97uYp3B2CB4eLqTMVsXNK1a4eyI08
X-Authority-Analysis: v=2.4 cv=Ue7E26SN c=1 sm=1 tr=0 ts=6b3397b0 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=ffGvJXY-v4IQiLLo8H4A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NSBTYWx0ZWRfXy6hgjLD2mdN8
 GAXrZhEhVS4cG7WAh8KMp2xjmwOZ/FGHd1726b8SIZXoT2HkCrBUnU2Np6bpnMvdQFfKXqX5RJn
 IHa+oBE5wkuuTlE1TZY7o+EdPtlCwzdedLAghY4HgPjloz3Y4IoZcFiGb7f207W0WHnGwatxnz4
 93y5WfYIcMfsokJV0M2YWl9rbAMkuNMR6sEnWsOpuhXntZdTeSnjtDTouHqGIpeMwWOt36dSAZP
 QRNlRutFDToamr8W0yzgf8iud1LuW9loxk1pL0oPiBmdOZt/LQfXXgG9WFIoY8tbyMQY2bca//g
 bDYDg31P8ZMU46nSmmt5nqCUH7SGQUqozrhLVypobfx4JeURtH/qYx060xSJoxT4XFdygV7HoB6
 LV4R1+SddyVPak7zbYILVTR86dsq/J/dquMgD27aME8yUQ+0yW0bg6r5tCPQ3JOLvdth1aKgwyp
 s/k9G5fTuNA1WoSk1Yg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_032121_416100_33CDEF7E 
X-CRM114-Status: GOOD (  14.49  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two independent bugs in the stmmac tc offload paths.

Patch 1 fixes an RX stall after tc block (flower/u32) programming.
stmmac_setup_tc_block_cb() disables and re-enables NAPI around the
filter update. If an RX poll uses its full budget while napi_disable()
is pending, the core completes the NAPI instance and the driver never
unmasks the channel's DMA RX interrupt. After napi_enable() nothing
schedules the poll again, so RX stays dead until the interface is
reset. Adding and deleting a flower filter in a loop under line-rate
UDP traffic reproduces it.

Patch 2 stops ndo_setup_tc() from accessing MTL/EST registers while
the device is closed or suspended and its clocks are gated. On some
SoCs such an access causes a fatal bus error. It happens on CBS qdisc
teardown after dev_close(), and when it races with stmmac_suspend(),
which gates the clocks outside RTNL. A new stmmac_hw_accessible()
helper, called under priv->lock, guards the register writes:

  - CBS: if the hardware is not accessible, only the cached queue
    config is updated. stmmac_hw_setup() applies it on the next
    open/resume.
  - TAPRIO: REPLACE returns -ENETDOWN. DESTROY still clears the
    software EST state, so the TX path does not keep enforcing a
    stale max_sdu[] after reopen. It skips the EST/FPE register
    writes, because the controller reset on open/resume clears them.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Hongmei Xu (2):
      net: stmmac: re-enable DMA IRQs after tc block setup
      net: stmmac: don't touch gated MTL regs from ndo_setup_tc

 drivers/net/ethernet/stmicro/stmmac/stmmac.h      |  1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 30 +++++++++-
 drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c   | 67 +++++++++++++++++------
 3 files changed, 78 insertions(+), 20 deletions(-)
---
base-commit: a786e9f71866ac875e994e166e555e1da57042c4
change-id: 20261229-stmmac_tc_fixup-52a5804b7ccf

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>


