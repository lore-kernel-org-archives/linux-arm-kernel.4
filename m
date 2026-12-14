Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97EEF606A336
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 02:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vFq5m2bx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7haaYQt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=skk2qQIfsiXhnwGPiIgCXJ8y7oshB4JpoIM4xRWWP7A=; b=vFq5m2bx1somfv
	Ar7y3cHLs470lpkUp/TNWECcYS0q8MIB8mgRHUgLogs8Ci1ki3Np/y0LaSoRA3+nK8H6s20DL3iFi
	6kcopGWmsbFHuTwcolQrbe5AJaVjI2V32S/dg3XkWz336hxa/Hveo8DDjy7MAb7ABZHhaeeM4Lik5
	0v7P6ujk7QIAwKeQLnsNql1w9J82vyMVjClO8Tx7zXf+3SIfRauZVMnn1AI7jtMW7qjGvZn60dV9K
	hG5phcuU8DibkYtFGOK5q0OVfta++vLs4hSu5q1xYWhhK2g9DNimObtP+qUCbWTyVVPHN+vIGtjnX
	eScAZ9bHtPJ7XKMmZkAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvWd-00000005zV5-48AI;
	Mon, 14 Dec 2026 02:10:52 +0000
Received: from mail-oa1-x2c.google.com ([2001:4860:4864:20::2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvWP-00000005zNx-2xZs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 02:10:39 +0000
Received: by mail-oa1-x2c.google.com with SMTP id 586e51a60fabf-4b8587b395aso1552710fac.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 18:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214236; x=1797819036; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=skk2qQIfsiXhnwGPiIgCXJ8y7oshB4JpoIM4xRWWP7A=;
        b=z7haaYQtUs6Jwofm5qlKzC5CCQ4nGgjRqKfWYPoj+RM/OFwkZHN2+CpFmCzyeGjAi7
         0AzVj/oiXVigKZeldjSWyoDTYJ5hWoid8mT87ocigvYRolItAQL9smubB9rwNCiLXBWr
         WkZFORDAo/IyRIrI/lLBYL3+2jcC5dlPafeeSwXFiA0xrvBQ5JJyH4pQFbdoVRD2a0iG
         +TpFguB2ZgebVYCUPRGeYv1S+0ac0IPQuLm3fJxExMfYE4nUvaTyVUKYC3CoTikiO/tn
         EuRb5aO3Ve2Z5gdHqbUkxixqZmefvRxhTVIeGxNbCv+zOFeDCl+Izmu5sHxQzZV13932
         rwpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214236; x=1797819036;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=skk2qQIfsiXhnwGPiIgCXJ8y7oshB4JpoIM4xRWWP7A=;
        b=DC4kBtYk0N26p/I+R0s8T30drkz4d8sgkvL8uZ75pGj2HLr+fQupie0FysHI6jeNdv
         ODTAIqJkqkZeKEk3gSO7PHkKK5SOd2ZGuPIQkDqevFDprICwQinsTbgCRY3+yXVsjHgo
         JjtvjDnqYhBT3hJrvi17ejChRH7Mo0CdoWLuZOmcSwUn6SBYCeLh45FDcGGrWzMw+8hS
         0uok+EBZroSx0loz4DON63nLxo/icKsMBYeTLtEG4tXf7IJD60M7F+1uFjaMYWdrSxiG
         1tFYtEaLK7MN3LUOkNQtgAGx6/w3cTTfP80Hb5ywtWlqSYmt1/0gG4PsXfIPgFB/PEFr
         iWAQ==
X-Forwarded-Encrypted: i=1; AL+hErE4/Gs70FMQHMDXQzknyeTsBoy9rL//nP/Ko+geEUzZnDLa0MHMQj27iYUzHly6GH/rmu0H38vN6rrP+jmM5O3c@lists.infradead.org
X-Gm-Message-State: APuU4Z+seFHU/f0SBMSwZW6Cgb3rF7XkyXJVQQSfFOwyUgIzJM9twcuq
	iiRTwR0pgs4loApkxBIBSNYTVgQmZeKniDKEtm193uTFwU4p+IvuaRIF
X-Gm-Gg: AZFdTZd0J1QQ4/fLWNGyuMNL3gGVFulKhQpO44cWy/XtfrwIlRpXydvrokUD9asOlMl
	8Sxc1/zr5jp4VSJLT5IOUF7tyECMSz9cFi+Hpcl5MWK6PANdBws6RJOgHdh19d8RWA5Gcrfe3II
	YjPByNLtdG0IvDQRD5DljAdaNG0lYluVyKkrWI4ngch+m20mz+XHnwIugivOjxfmTUjohV/uvky
	0nIuZrIGzBjkQwu1PZiPd2IDmG3U1YB897REsd5EZxcJD4m3SaQxZv93vdnpnIHtCElMdfqNWfd
	ojqeKmybzeHh/jxbB3Y68gGUSWk+20TlvlTC5hDi4DHc9vqQgGFzZEyStGyEUan4ah4W/lGUc/U
	KuOXaGngM8SzEPUT5/QpZa2aXpr6mZNWaVKjNRcTcG6nyMVGR4r0XPXbganFUJAre5IKbPbWgz+
	4eNWEiHZbm9dNYeIf0n9F9RtRZD3A3PaBx54OEJAUVjKE1O/dZAJvVk2yPoFOAQwmiCMULy59+L
	W1eVusPZcOz4Kk6AwYOpI7q2BzFU+hBz0UAByMeex1+xAcOVeAxi8/1A3NHmCJ1N+/2Gp5SyJTO
	nP020Sv68HHfWModmUu53cvH8QaVs3ZM7/O3ZrArnFAvqmZDLWkxJQvGO0RJuGzbB6dh1HnzeYA
	ZX5iTK/JG8tPQcBYTF5h1j9GefNjZUA==
X-Received: by 2002:a05:6870:1b84:b0:4ad:5e50:9ab3 with SMTP id 586e51a60fabf-4fe2aa24442mr6033594fac.21.1797214236471;
        Sun, 13 Dec 2026 18:10:36 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5afad116sm4149385fac.10.2026.12.13.18.10.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:36 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Anup Patel <anup@brainfault.org>,
	Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
	Beleswar Padhi <b-padhi@ti.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Huang Yiwei <quic_hyiwei@quicinc.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kumar Gutta <vnkgutta@codeaurora.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	Manivannan Sadhasivam <mani@kernel.org>,
	Nishanth Menon <nm@ti.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Raghavendra Rao Ananta <rananta@codeaurora.org>,
	Rahul Pathak <rahul@summations.net>,
	Rob Rice <rob.rice@broadcom.com>,
	Samuel Holland <samuel@sholland.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Thierry Reding <treding@nvidia.com>
Subject: Re: [PATCH v3 0/9] mailbox: Fix locking, lifetime, refcount, and bounds bugs
Date: Sun, 13 Dec 2026 21:10:32 -0500
Message-ID: <20261214021032.2367687-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213160241.3094679-1-lee@kernel.org>
References: <20261213160241.3094679-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_181037_776127_29ADE554 
X-CRM114-Status: UNSURE (   6.08  )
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

[1/9] mailbox: qcom-ipcc: Skip of_node_put() on phandle parse failure
      commit: 9cdb12c0225d
[2/9] mailbox: ti-msgmgr: Use unsigned IDs in ti_msgmgr_of_xlate()
      commit: 8fe25d747b31
[3/9] mailbox: riscv-sbi-mpxy: Validate shmem bounds in message send helpers
      commit: d4f6c94319de
[5/9] mailbox: qcom-ipcc: Remove IRQ domain via devm to avoid ISR use-after-free
      commit: fa59fd7d2997
[6/9] mailbox: sun6i-msgbox: Use devm for clock and controller registration
      commit: 88bdd31b74e7
[7/9] mailbox: sun6i-msgbox: Synchronise IRQ during channel shutdown
      commit: 41cdea157165
[8/9] mailbox: arm_mhu_db: Initialise channel registers before controller registration
      commit: 0621adb3ae25
[9/9] mailbox: ti-msgmgr: Return -EIO on queue error in ti_msgmgr_send_data()
      commit: 44e07978690b

Best regards,
Jassi

