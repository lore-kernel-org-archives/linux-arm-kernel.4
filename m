Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D931606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 23:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iRw+Kn8t;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRINRZIe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=913b4U+rVMg7bP6UZ+LyQKp4iDPnLz9lVo1/axJQYdA=; b=iRw+Kn8tcwysvlEaZ7MmOhjRhD
	HSajaBoIApxS1qRw4moastb3KehmGOwwpNiuA3teyZQlnK050IrCvIQA9xwvhnh3XwWEc68JE7TkG
	7TliNINEBIcU9PQKkcmgAgcWoqjG3RT3G6U8X2w8OVtU9Z9czHU0QiUKAbjpwhnb7ZeybDCe8qSZF
	F7ar5QGwh6u+V81//dHYPwE3HhUnVJsC/L5651ZNn7m+2aw2QB7BpZMglL+yul++yEkNDraKwDfVM
	XT7wf2/8obKOn/L/bycKQtc8tghiHGQRY57YZBCiE7ly+Sq/sD6ZsjZljW6Qbwex26O5xjUB1neUc
	a7Sb8oDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhESu-0000000GnaY-2mrU;
	Fri, 25 Dec 2026 23:12:48 +0000
Received: from mail-dy2-x0b.google.com ([2607:f8b0:4864:36::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhESr-0000000GnaC-2kiM
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 23:12:47 +0000
Received: by mail-dy2-x0b.google.com with SMTP id 5a478bee46e88-38aa1aaadeaso589570eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 15:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798240364; x=1798845164; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=913b4U+rVMg7bP6UZ+LyQKp4iDPnLz9lVo1/axJQYdA=;
        b=uRINRZIeB5rEVllLwgyI4yftgMU+Ne2R1Kn/jTPgVikcuBoN9sb/qaYVdyiX5dLGdP
         OzRAZUEVQGi8Kl9FM4yZLXSpqplG4BWx0DOXov7dod4oYfxkoeqmNuTttCuNt0BJ9VCi
         RXqU+Ow2y/zqRAvGM4Fs4YofpJ/p9Lxy3pseJFiLuY9dQVu72tWQ5aySDwj5uR5p1Im9
         hQRbg13yHkfcn5o/paicYMnwWlK9mNO9W2cOdQiXYVzc+FIgwamJXueURzDBdcc4A4HU
         KkQ+spjeMCTooYTARNaVkczXFWRnEH1KJs/TVZJ5R0vFGwzVdU2766Vy4xZbZPSPdzf5
         bZPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798240364; x=1798845164;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=913b4U+rVMg7bP6UZ+LyQKp4iDPnLz9lVo1/axJQYdA=;
        b=jzXUf6GObK8n3sKt3eH5417f6FiGoKz0ZFAkyzqh6+QLVx+l56n+JIALtt3pTtyW9k
         bY/UWE1HcNGbpNcRE7TycEIaKHAnZtR/Hw9TMwLb4L/phmfZEaCXSp9fY3uqo9tzpc6X
         g/j/sgfliOfDDDV0kBvPArTNsYnx2zGqs3xJJggKH16dXoCxxlYEkq2Rihf9iYAOl99q
         bJU5K2T6XGatxuMoZShP4kyJVB47DuRpbvzGMjnNnSn1PBMQ7jmdIump1E57ZwzBFcdV
         33HpohWVq5JOCWuOOBNW27L3STfPRJZ1771tcKYmpWP9PuiaCqAX6alaCHQg7ThvP8h/
         4yRA==
X-Forwarded-Encrypted: i=1; AL+hErEWrCJNEC8j+3KCGToc4UaS+FEobb0rA3R+MmWEP/a3CyOLI7oCmvzBZBlS8ePXiYbPTetrr7/vLLjphkEB+fcE@lists.infradead.org
X-Gm-Message-State: AB4q+uEzvt5qVylP4MWZ9I4lq7yW0CkdbISLeGH92DQK3inpT/5T9NI6
	jBD78LSLNfHHZnNjRqbZlxdFU+THKRAsKJF/WUO5/MLO0KTfvfevXbHZ
X-Gm-Gg: AZFdTZcXKIxbMR+MUwkYwCtTaiGVVnghp9HMOLYDpDjn4YbOYfKhzfq4c7wsvHeXf5T
	jsnMS2MruVjTirB9vnIpaOTpjyCiW+EkHQkYdyREH6fCgeUW84CPzeeHHOTrYxyZOK6AqePe8HE
	2DBk1VzTtuT/pof+RpYwOVr/P0va96QoMcRngTXID+xqcQXicRT+cfJM4uZxQzX1cC9xyEf4KgH
	szkyHADD0rUPn4xdh8zk4OhVtvrQ6k+q0vmLrElc2CA/Gw/g/lycWTLaQRwMH5Nc6vcigZAaUyS
	SfAY7W/c0gQzkeneK6Ky7usrh5zm/GzvrGkCSt3E7iM33RT8tTzchaJCo0cCtseLRFS7Il9y0gV
	Qjfzk0eXe4kVLCyfJkpby3O4I6aeNp0V4KNSJSEa//aqxgjDCYULhihO+otdhFBRBsAUA75Vm0F
	EHxLf5Sd2W5Y8WhbUy2qebeshmzX9446/3Fmol9wsYL/ubXVYWdjolKvAa2e4D+99VTQOakdRjF
	fThfFKfUKWjAkGBMZq6SBfzns+OX1Hpr3y/BPpyXrgyn1QY/aU1dpUK6qj/f9X7z45AiT4GPYIu
	NckErPQyTyI+xgUtF3e5c2uja9cFT4Y/k253Pqalmfgd7eZwfEvncF+D4Z0Cozc1OJFXGFqYQIE
	Zidc8cVAp6Tx9spOnGvF1XZI2SRj5mMbl+5Umx5Cd7HtvUfQA5XCmaXx4qNapCWVEob7m09gILg
	kc30Xb0CYCnpk+pNct7Xs=
X-Received: by 2002:a05:7300:2148:b0:38d:1c2:d945 with SMTP id 5a478bee46e88-38d01c2dae6mr17215086eec.17.1798240364222;
        Fri, 25 Dec 2026 15:12:44 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm28373076eec.23.2026.12.25.15.12.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:12:43 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Balint Dobszay <balint.dobszay@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Jens Wiklander <jenswi@kernel.org>
Cc: Sumit Garg <sumit.garg@kernel.org>,
	op-tee@lists.trustedfirmware.org,
	trusted-services@lists.trustedfirmware.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH] tee: tstee: reject an invoke request without parameters
Date: Fri, 25 Dec 2026 23:12:24 +0000
Message-ID: <20261225231224.25818-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_151245_693676_11A80302 
X-CRM114-Status: GOOD (  11.23  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tstee_invoke_func() reads the shared memory ID and the request length
from param[0], but it never checks arg->num_params. When TEE_IOC_INVOKE
is called with num_params set to 0, tee_ioctl_invoke() does not allocate
the parameter array and passes NULL to the driver. If the session is
valid, this leads to a NULL pointer dereference.

To fix this, return -EINVAL when there are no parameters.

Fixes: c835e5a3153c ("tee: tstee: Add Trusted Services TEE driver")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 drivers/tee/tstee/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tee/tstee/core.c b/drivers/tee/tstee/core.c
index 79ae5d161638..1415673e7874 100644
--- a/drivers/tee/tstee/core.c
+++ b/drivers/tee/tstee/core.c
@@ -172,6 +172,9 @@ static int tstee_invoke_func(struct tee_context *ctx,
 	u64 handle;
 	u16 opcode;
 
+	if (!arg->num_params)
+		return -EINVAL;
+
 	xa_lock(&ctxdata->sess_list);
 	sess = xa_load(&ctxdata->sess_list, arg->session);
 
-- 
2.43.0


