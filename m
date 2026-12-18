Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD79606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 15:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r4o1rxJL;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=jVbUboFv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=de/R9rjJfqDYCd3jqB7aI4J0QA8Bhv6LwUzWwmrVd9Q=; b=r4o1rxJLwqXyW1
	reJ+Lt3WWSlsfok0cnmfw8y+A6UoE8tiijgY0BTyCyV3i6DQs36s5DbG8HGHYAyhXxvkO9s3ZISuk
	+3YmJ0B5MRUNp/e6wkBIzBYR909vfS0FIRJtS60ePoXwzBB6zeMlHmX9uIeF353KjAZsXAIUz4JXx
	b7OnfL+CJmxvOjKbjUdtcGMHOw7pRbT/wXdzMeEyq9kaNnWRlwXAKJ94sv/jyEj47M07GsISOYecK
	B4rBXuK8BQ57HFrTMMrHK7+wmmJ4ySKY2ZTsTvvhOdVPzWLzmolCet+pQGJUPiB/5Sphx7A/3VTkf
	Zu+O6jVnKI4vaANgRDmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaCo-00000002yeg-0u1D;
	Fri, 18 Dec 2026 15:49:14 +0000
Received: from smtprelay0010.hostedemail.com ([216.40.44.10] helo=relay.hostedemail.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaCl-00000002ydN-3TjA;
	Fri, 18 Dec 2026 15:49:13 +0000
Received: from omf16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 597F4C0886;
	Fri, 18 Dec 2026 15:49:09 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf16.hostedemail.com (Postfix) with ESMTPA id 1A7232000E;
	Fri, 18 Dec 2026 15:49:07 +0000 (UTC)
Date: Fri, 18 Dec 2026 10:49:05 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Torra Sowmya <sowmyatorra@gmail.com>
Cc: kuba@kernel.org, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, linux-wireless@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, kvalo@kernel.org,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] wifi: mt7601u: remove unused trace events
Message-ID: <20261218104905.0a552465@gandalf.local.home>
In-Reply-To: <20261218065156.5637-1-sowmyatorra@gmail.com>
References: <20261218065156.5637-1-sowmyatorra@gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 1A7232000E
X-Rspamd-Server: rspamout08
X-Stat-Signature: iey6jh8xfx4j9h7ny1phokikndswb9r5
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_2
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX198m5YOgoF2X/KENiyRE2GRlptz990joS0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=de/R9rjJfqDYCd3jqB7aI4J0QA8Bhv6LwUzWwmrVd9Q=; b=jVbUboFvXZbkTZlYw+yGmffZTEVNEJUs88TZ0OObE/MrYD9aFxuaqLNPJrz1neFW0RUONgyHs5EiBfIpHXkvC4EOqRL7cj/a7Li6zAVPdq10VgCaXU3UxtztJ8g/Amfdxi/kZyPqW//CGefat8zhLsiLrevSI8mWxAulFA2zpyM=
X-HE-Tag: 1797608947-617904
X-HE-Meta: U2FsdGVkX1/ZF/UXJ5Hz7qsTd1sYKUWK0q1zNyOXRjtBPiJblOPDOWy/amKnbkUa+vEwtcDwQ5aq3aPFA6VR/RJr6XZtX/wR4npLIgSNbSAILUZ7e6Er5A+HGhhK9vL2efZApPhIBBfjxWBZ9etuWbOt1MFCGnzzcv5O37/QNO6vG8K6ZFCOKi8bxgHuTXdXxgVkMRJ1Tj48360cj5CHCNOFrZih9rU4snYKC1jP/Bgw+a5cY8yBxefDVdZ3OH7a93tvTNtsi+gNE4zdNnroDkJ90uLHa09DND7C+rXxbxyqY2H0H3XkMBKypCHQ0zirNiGe7gyaXhwsg5qE9Ym9HkHxQd39hksqlCr45GuV73/h7KBaexMcAwxhat2w0DzETRoAGAxLT2oj2nRIUg15nA==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_074911_938133_80134311 
X-CRM114-Status: UNSURE (   7.82  )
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
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 12:21:56 +0530
Torra Sowmya <sowmyatorra@gmail.com> wrote:

> Commit c869f77d6abb ("add mt7601u driver") introduced the ee_read
> and mt_tx_status trace events, but no callers were added for them.
> Remove both events.
> 
> With the tested x86-64 configuration and CONFIG_MT7601U=m, size
> reports a reduction of 3588 bytes in trace.o: 2228 bytes in text
> and 1360 bytes in data.
> 
> Fixes: c869f77d6abb ("add mt7601u driver")
> Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>

Reviewed-by: Steven Rostedt <rostedt@goodmis.org>

-- Steve

