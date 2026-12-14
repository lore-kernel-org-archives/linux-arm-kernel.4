Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9283606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 02:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3/mxYGm3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqnXsYLK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/HRljFhSoAokdEWF2O/cOrfZZDiSgUORim0Tn7ashns=; b=3/mxYGm3enaCtT
	pIJW4y6Fud1mbZpypFNwqbzDUG+wgGIihtlSc42Vnf8j8V1Ib8N5yuTgR82alQBeUcY4+94A2c/Qv
	cEC7SjhtX6qBc4jMppVN2B/bnLfeIkFUtC+77jEhX/rwjUIqNR8BDdzC0mhMoboYrasSN0NJMhqBB
	Te9a1XtqQPE3vhvfZtHVMKk4fMKjd7xH5ThRNK28rQyPdtK9xq69KtOL8EgnaZ06jUAjd0GyKMKTe
	bcNMpZJyr33jRXlfHa1m0aLcIkNV0bhmhAlf8N4EhNQU6NJ15dF8BMJVenyjWSzXJGEyfRD1DrxfS
	CrgBKrtkYS8zEhoZT4sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvU4-00000005yxv-36oB;
	Mon, 14 Dec 2026 02:08:12 +0000
Received: from mail-ot1-x32d.google.com ([2607:f8b0:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvU1-00000005yxc-3Y2a
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 02:08:11 +0000
Received: by mail-ot1-x32d.google.com with SMTP id 46e09a7af769-8479f46ecd8so1215579a34.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 18:08:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214088; x=1797818888; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/HRljFhSoAokdEWF2O/cOrfZZDiSgUORim0Tn7ashns=;
        b=dqnXsYLKOrbPTM/UygFv6Rk0qy3HqJk+OR7t+RUFCXuTFmtH79mRKXOMvRQOPHGio4
         QVUEDEM60QGGvcX9o/8jqSWuaXuOB8tNByLeAogNX+yRbBaqAu49uS+ajS2lxY/jT9gF
         UI+Bx9H1KFcuyjN/pSzUBol1VVd6dn/hoGOnqy9Qeuepz3NgXJZX2lOU4K7+k/axjkhi
         aswyIjIZVDBYYY/7NZ1sFQFM/39iq6NN/WLyLmXwKkk6iwutawP/ZZ1X1iWJYlQafKOH
         z+7klz2jpihaFwkr93ST2TqTbf3gFx8818xbmujEPhJ7goQivUwElobWID4e8Bmtqb0/
         XENQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214088; x=1797818888;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/HRljFhSoAokdEWF2O/cOrfZZDiSgUORim0Tn7ashns=;
        b=boXJiVYFabhWZR9/qngKzZEznfzGd2l9mh2jJORklZf/2V6/C2701aoIBDKkwJ6jDh
         FmT/+D/e7DNp1deylk/Co8yaCK706wNro5WVb82yxpGwHtLKiPlWidIIMPwW1uomoVIn
         PIQFeFZvpGu34BcAXO0weA43jh5CsfPjEQvqTvf1uYuQwkjhKWp2HiAcCGBiWLnuff03
         HOJjmL5SVTpEJEjIlSCe37LPNllTjgatcQlpUjJSYSrxbH3UFy0CDnanq0EGpB1l293J
         /PB+VgjKbXG3up6lI3fgxI1vMV5aGb8+qkvYniXmqqZ+qRGG6nwWC81ElWO333PCjI0z
         welg==
X-Forwarded-Encrypted: i=1; AL+hErGA7PLqs3Uo4IZhFPRj8GtBkMouzD9IqgAEZj/GBeE0d9RtmpfZ1mfRoZKbTZ7kHiPCZqcoxDD9HeYl3cOnruZh@lists.infradead.org
X-Gm-Message-State: AB4q+uEzyMKP/1qp4dts+Sw2AiBd2CEaomj9nAi4SeZDSCorgWsm4bdj
	hNLoi44FhpnG7nPwx+JdGDXpCB0puSIeKhk5XeE9SfSRHfioMpl1qQzZ
X-Gm-Gg: AZFdTZcOHM030BPASCxI8vogUxWtToJiVQI8B3C6GhdyRiMetl9kRVUwp/XdrNH8bAR
	svUbMCzg2BUfvvbX6ArncN25/0/DfUFb3MTvVGpK9BLr3w8UbEZ66NTgYCLuPzNONembpo/icac
	tRbGS/6sfwvUD0rPvfLCv/ltW2+bJZdkajFBuVcR8qT7When6Jj+thMBxH2Jw9/CosJbsibunC6
	HA3qe6K2VToLUdmh3K8KUanCl+OVDHQPqeG9K5FnRPMVM3wpfE7TmixwedBaWVLuGY7Db2nYYQm
	GTL0g1P88B+nefcDMX/M/2eaLaRItbGBo0fUM8YnvzEFSw/2K3Et5/A8mhRkg9kAL5mO/QrB5bG
	TMYHSUFyOATRLOGyJAUthFNtwKdKvxJXYpE5YzMZ/7Xr+7w2eAL42ZS/yvbypd9Bu5m8d/ddbua
	qh64dsMI3myFwE+zKxyPFG5HRmh2VNyAVKtu2gqDvyvr6QlkSel8t6BaoZV4TjIDyFzjwaOF1yb
	MmXRaDM/4HqyPWcrKQVujmgZw73VJ2iwPAnZLAjOYaw/eGQAy9kl6e0mRn2giiSBEPjI/Cmv0a9
	OAiUBfK1wIU25QZWsjCeXY4Nus6kdeOxmigENk8jbeGMDFO1uMNXVV20jsMf4YqZ5P6xPGaab4g
	kS0MiysnME93yWJc8O90/+vquhXCHYA==
X-Received: by 2002:a05:6830:640f:b0:7fa:ab72:9e04 with SMTP id 46e09a7af769-86475064fdcmr5095488a34.28.1797214087496;
        Sun, 13 Dec 2026 18:08:07 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fa4628asm4337177a34.0.2026.12.13.18.08.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:08:07 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Zhu Jun <zhujun2@cmss.chinamobile.com>
Cc: michal.simek@amd.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] mailbox: zynqmp: Put the parent node after reading buffer resources
Date: Sun, 13 Dec 2026 21:08:02 -0500
Message-ID: <20261214020802.2366461-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261112071640.154439-1-zhujun2@cmss.chinamobile.com>
References: <20261112071640.154439-1-zhujun2@cmss.chinamobile.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_180809_888409_38958275 
X-CRM114-Status: UNSURE (   5.19  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied to for-next branch, thanks.

[1/1] mailbox: zynqmp: Put the parent node after reading buffer resources
      commit: b3d62a9fe147

Best regards,
Jassi

