Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC226606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 10:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mEbt+lsM;
	dkim=pass (2048-bit key, unprotected) header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=C5947nPV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yxMDv18O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=l5PiqIYp0VFzjjwJCoWJqz4viCXSYyuH8/vfvDtsqU4=; b=mEbt+lsMvjurrZ8kSaHoYl2zOx
	sKv2gu6le27cQheFB/6lQHKDzgDwmH0mTZtkFAGqhjzYyRqxysm7W1plNJXDaseA7r9GOqkFLfZ1l
	aKcOWCpHEIOyQbKquS/CoEHBz6c2gWfmhEIVWAldRXgF2Q/5onxZEkVv7f2/iTVysXSus78QaU/dA
	GKqI+7DJF6g9sFu4A43DZ3hI6pdpYrH99XXwIeX+UcqfxZ6+4pxpw/5NUYJoQF+taqISuX6IaE/tV
	BN7UTbTja9i15mna7pK88u7Q7W8QlaLLn6wdCfBgu9WL//RTKmPFKJXWL5v1jRPuA4XSheEtNYgiK
	LQbMiNbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjwTo-00000002PCK-2Cde;
	Sat, 02 Jan 2027 10:36:56 +0000
Received: from fhigh-a8-smtp.messagingengine.com ([103.168.172.159])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjwTl-00000002PBT-2mdc
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 10:36:55 +0000
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 7DAE114000E0
	for <linux-arm-kernel@lists.infradead.org>; Sat,  2 Jan 2027 05:36:51 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Sat, 02 Jan 2027 05:36:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=astier.eu; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1798886211; x=1798972611; bh=l5PiqIYp0VFzjjwJCoWJq
	z4viCXSYyuH8/vfvDtsqU4=; b=C5947nPVh/AOXXKnFyDr5sTlUj4tb/fQrGsCx
	9GO2SxPcv1uYaT0MIXjRM5Wr+oaSjxn0Jwxw/XoP1FktTn+4tTEjIs2JpXq9GMWt
	jVCjkxbjkzUfJctksgH8LbKQLxrxaSzobY3NVSe6UUgXcFjKpHu5t7EsJMVozjr1
	S+ofMVZo9tMTlo2Xlp+BbEo3oLSvetPVkda0IK0XiK9IzKRPHikoyvksSr9N7wJF
	S6OYl1R3XJ5OVDlswEq7OAaRrwx33OTNW5fLq2qiBwM92dAqKsfXbR5pqoq5mAzn
	HMIa2APC4lFayQ+GyUzPWD7JSMYYIXX2C3yBrMYSb6edXHXxg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798886211; x=1798972611; bh=l5PiqIYp0VFzjjwJCoWJqz4viCXSYyuH8/v
	fvDtsqU4=; b=yxMDv18O7ZF7+ajFiSpE9Q7V3BQV4bW78Ad4ZKL8V5BP1uep6zb
	sw3VzeNJIabcYBIbS/Oj/l2bqdXGODskY2wAWmdPWuEnCjTiQEptCf2j1v+7CxlM
	Gp12zf5y79PR2H8ffszofT6KNHCX5xZYRHylQLjxZwKbk27zFpxh5SjnF1lEJ5Va
	tqNQypijQ6ok+uaU2FrQzjlMWbtniqmYPdomrqwZ7eFBjfywUiYkIaLLjy8GBa6B
	xxQ1i51OulgjEPQypR3wGG4iQLolqPixaF9xWEHr2OlQ+9PvbJkGol2JAxB8AAjd
	uGh7fWCnQxDMjbG4NP9H+lzq+MTI2bW3uvw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=astier.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798886211; d=astier.eu;
	mf=PGFuaXNzZUBhc3RpZXIuZXU+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm1:rsa-sha256:XqI8LiLlG+cBPPqqCkJENg1jYZUHnaHL/+xuqj+RA99th0L
	uxsuTLgPe8QVhBEO2Wx3QOoqmlNmtrRkWyJqrWwUsjj+eA/502/QWDVPiWxPRCb1
	WKx0SNrDHfMJ+DPxs+1SzXoAYo2PWElJVWMoBnMlDB2mw+Bu8YRDLUZJiPBXWstG
	WqdBaqr7iWk1lRsYz4E6EguZLYFp1xArzw5UWwdNV+WRVWeSOlSNqEVbK4A2Q9PP
	e60GX8Fed0OPpPUsRAMw1ugfQYFPwQc7lrtNoT+YYEyVKwpM6vqkUA80Z1NK6c41
	JaeNzJgu3MOxGc6R8umJ/YdxT6+QY5HIMgPOuYA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:jiNOkAQH5D07kpC+nDrxFbQCkUIdCCAmpyluTWnRpE4=:xvU/sLhI2vwvjzIt9TCxBQGAzq1axRXiAF/mKVi36Yc=;
X-ME-Sender: <xms:QtM4a8d7ewFou0RVl31TMYObFaq-RaK_AvHMHGSSBAnbkMRQy-GlcQ>
    <xme:QtM4a-oz3lHrTbpR6BfPLQ7YZ_PKiJZVnaK3qBe05o3rMWewGwn5HYXJQC4P3YBVX
    rlOL0LellpJXbpB4ua1Zxl9Yq3Mk12yWv4WJCxPm1EdENTJgF15eK8>
X-ME-Received: <xmr:QtM4a-NS_w5H7o6JaH3rb6-zQ7BtLaZP6olN_eijQnDyCDjghH5wyc0hGP4TmkN7m01r5439Ix-Btlmm5CXYPA>
X-ME-Proxy-Cause: dmFkZTE5+dmw5Us461SWCm3hiSai4x+KBCD1GLSCIk3nwDXLuUtzI0yFAmc0T1mZ8BhEPe
    jWkRjayFm1p8LF8n8E4X3LF3AIQ1MVj+Md96On1rRWQicQ28e2m7ydisgpUxkJ2lzN9/Hs
    HkuIwwSDAm0steB1kOzvkKowQ2iMhU4hYjhkN0yz+3x3Ybf8Dt+6oFDeabWd/gXGASMbcm
    wZJ2oW+BDqBpVi+YBU37yCky8E+LKkLnD7DaThwR9IQ3lMYEQ7u9YjxDCr5ZalAnVoZf+Y
    zGwUFigZGrdRsDTIhzrEUnY4TDh6M71mOxAMddBadKiWoDwk1nAuj1GL4+pVl7WY5ZjySi
    1Jjk7adVgwvBrX6BtYQTL4lke7VrTSIkVCLk4LDD/7wlXmBkhmJLo4HxndoFK7LIvN0U5+
    bKH0PHWsxs7Q2vhFP9zN/3SWVCic88F6gMRX1Y9SyVKn7RY4+ca+AeysInjHW8WTpBbUQv
    FMpQLQOg59/wrQRJQRSorxZgC8nnwxN5AW5Ac8jD9C7bRV7RddB0wSPWTZ1acORyBEu0xm
    ZWzEkXWedHT060WIk9tZn28wd03P7kr10k/7J8WNaCyxewfPOOIZATvAeQy042VMhwRjaH
    zmUYNWHFnwCyCJCAiPjGjkfmf3HLGPPW1S1r+ZmxVPX5a+Rx1Wo5m4cdxl1w
X-ME-Proxy: <xmx:QtM4a5gjPoJdHBy2QQgKaNDV3A9J7_HEZd5reSdTKlvv-ims5H1Q1g>
    <xmx:QtM4a5vwNVx0QRkCsrb92q6_Sn1PhrpzkGRxiP-pJrf1GvxjJeTKlA>
    <xmx:QtM4a1i1eyLKcurVzWq2sLnQQunDpeHsHE48TfGKeMl0Li-5ntMDPw>
    <xmx:QtM4a3Ye16wTGLztSa-Vnb9zTBTrYjD-cJON57jLTHVexYbdp-RTQQ>
    <xmx:Q9M4awkpKoQPYzIwG7WMiXKSqaYH5vzfebsJu8dz2n_jBfC6_j_YgJPH>
Feedback-ID: iccec46d4:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 2 Jan 2027 05:36:49 -0500 (EST)
From: Anisse Astier <anisse@astier.eu>
To: Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	Anisse Astier <anisse@astier.eu>
Subject: [PATCH 0/2] Bluetooth: hci_bcm4377: suspend and resume fixes
Date: Sat,  2 Jan 2027 11:36:41 +0100
Message-ID: <20270102103644.350119-1-anisse@astier.eu>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_023653_909759_3DD068E7 
X-CRM114-Status: GOOD (  10.52  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The series fixes an issue with resume for my bcm4378; the bug is easier
to reproduce with powersave or powersupersave ASPM policy, but should be
reachable in default policy too.

I'm hesitant to add Fixes: because this substantially changes the
suspend/resume implementation and I'm not sure I'd want it to be picked
in stable release too soon.

I don't have all the hardware this driver supports, so collecting
tested-by here is particularly valuable.

First patch in the series was sent earlier, and a reviewed-by has since
been picked-up.

Regards,

Anisse

Anisse Astier (2):
  Bluetooth: hci_bcm4377: fix completion ordering issue
  Bluetooth: hci_bcm4377: add ack mechanism for sleeping

 drivers/bluetooth/hci_bcm4377.c | 70 ++++++++++++++++++++++++++-------
 1 file changed, 56 insertions(+), 14 deletions(-)

-- 
2.98.0


